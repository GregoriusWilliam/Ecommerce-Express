
const rateLimitStore = new Map();

function getIp(req) {
    return req.ip || req.headers['x-forwarded-for'] || req.connection.remoteAddress;
}

function getRequestCount(key, windowSec) {
    const now = Date.now();
    const windowStart = now - (windowSec * 1000);
    const entry = rateLimitStore.get(key);

    if (!entry || entry.expiresAt <= now) {
        rateLimitStore.set(key, { count: 1, expiresAt: now + (windowSec * 1000) });
        return 1;
    }

    if (entry.expiresAt <= windowStart) {
        rateLimitStore.set(key, { count: 1, expiresAt: now + (windowSec * 1000) });
        return 1;
    }

    entry.count += 1;
    rateLimitStore.set(key, entry);
    return entry.count;
}

function rateLimiter({ keyPrefix, max, windowSec }) {
    return async (req, res, next) => {
        const ip = getIp(req);
        const key = `${keyPrefix}:${ip}`;
        try {
            const count = getRequestCount(key, windowSec);
            if (count > max) {
                return res.status(429).json({ message: 'Too many requests, please try again later' });
            }
            next();
        } catch (e) {
            console.error('Rate limit error:', e.message);
            next();
        }
    };
}

const authLimiter = rateLimiter({ keyPrefix: 'rl:auth', max: 10, windowSec: 15 * 60 });
const checkoutLimiter = rateLimiter({ keyPrefix: 'rl:checkout', max: 5, windowSec: 10 * 60 });

module.exports = {
    authLimiter,
    checkoutLimiter
};
