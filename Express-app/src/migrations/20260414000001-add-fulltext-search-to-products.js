'use strict'

module.exports = {
  async up(queryInterface) {
    const q = (sql) => queryInterface.sequelize.query(sql, { type: queryInterface.sequelize.QueryTypes.RAW })

    // 1. Tambah kolom search_vector — skip kalau udah ada
    const [cols] = await q(`
      SELECT column_name FROM information_schema.columns
      WHERE table_name = 'products' AND column_name = 'search_vector'
    `)
    if (!cols || cols.length === 0) {
      await q(`ALTER TABLE products ADD COLUMN search_vector TSVECTOR`)
    }

    // 2. Isi data existing yang search_vector-nya masih kosong
    await q(`
      UPDATE products SET search_vector = 
        to_tsvector('english', 
          COALESCE(product_title, '') || ' ' || COALESCE(product_description, '')
        )
      WHERE search_vector IS NULL OR search_vector = ''
    `)

    // 3. Buat GIN index — skip kalau udah ada
    const [idx] = await q(`
      SELECT indexname FROM pg_indexes 
      WHERE tablename = 'products' AND indexname = 'idx_products_search_vector'
    `)
    if (!idx || idx.length === 0) {
      await q(`
        CREATE INDEX idx_products_search_vector ON products 
        USING GIN(search_vector)
      `)
    }

    // 4. Buat trigger function — pakai single quote escaped (bukan $$)
    await q(`
      CREATE OR REPLACE FUNCTION update_search_vector() RETURNS TRIGGER AS 
      'BEGIN 
        NEW.search_vector := to_tsvector(''english'', 
          COALESCE(NEW.product_title, '''') || '' '' || COALESCE(NEW.product_description, '''')
        );
        RETURN NEW;
      END;'
      LANGUAGE plpgsql
    `)

    // 5. Attach trigger — skip kalau udah ada
    const [trg] = await q(`
      SELECT trigger_name FROM information_schema.triggers
      WHERE event_object_table = 'products' AND trigger_name = 'products_search_vector_update'
    `)
    if (!trg || trg.length === 0) {
      await q(`
        CREATE TRIGGER products_search_vector_update
        BEFORE INSERT OR UPDATE ON products
        FOR EACH ROW
        EXECUTE FUNCTION update_search_vector()
      `)
    }
  },

  async down(queryInterface) {
    const q = (sql) => queryInterface.sequelize.query(sql, { type: queryInterface.sequelize.QueryTypes.RAW })

    await q(`DROP TRIGGER IF EXISTS products_search_vector_update ON products`)
    await q(`DROP FUNCTION IF EXISTS update_search_vector`)
    await q(`DROP INDEX IF EXISTS idx_products_search_vector`)
    await q(`ALTER TABLE products DROP COLUMN IF EXISTS search_vector`)
  }
}
