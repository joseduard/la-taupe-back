const Sequelize = require('sequelize');
const sequelize = require('../database');

class Establishment extends Sequelize.Model {}

Establishment.init(
  {
    name: Sequelize.STRING,
    address: Sequelize.STRING,
    phone: Sequelize.STRING,
    siret: Sequelize.STRING,
    website: Sequelize.STRING,
    sitting_places: Sequelize.NUMBER,
    description: Sequelize.STRING,
    email: Sequelize.STRING,
    slug: Sequelize.STRING,
    lng: Sequelize.DECIMAL,
    lat: Sequelize.DECIMAL,
  },
  {
    sequelize,
    tableName: 'establishment',
  }
);

module.exports = Establishment;
