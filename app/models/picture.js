const Sequelize = require('sequelize');
const sequelize = require('../database');

class Picture extends Sequelize.Model {}

Picture.init(
  {
    picture_path: Sequelize.STRING,
  },
  {
    sequelize,
    tableName: 'picture',
  }
);

module.exports = Picture;
