'use strict';

module.exports = {
  up: async (queryInterface, Sequelize) => {
    await queryInterface.addColumn('carts', 'cart_attributes', {
      type: Sequelize.JSONB,
      allowNull: true,
      defaultValue: null,
      after: 'qty'
    });
  },

  down: async (queryInterface) => {
    await queryInterface.removeColumn('carts', 'cart_attributes');
  }
};
