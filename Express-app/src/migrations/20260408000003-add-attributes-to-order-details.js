'use strict';

module.exports = {
  up: async (queryInterface, Sequelize) => {
    await queryInterface.addColumn('order_details', 'order_detail_attributes', {
      type: Sequelize.JSONB,
      allowNull: true,
      defaultValue: null,
      after: 'unit_price'
    });
  },

  down: async (queryInterface) => {
    await queryInterface.removeColumn('order_details', 'order_detail_attributes');
  }
};
