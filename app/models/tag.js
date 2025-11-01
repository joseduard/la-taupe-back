const Sequelize = require('sequelize');
const sequelize = require('../database');

class Tag extends Sequelize.Model {

};

Tag.init({
    name: Sequelize.STRING,
    picture_path: Sequelize.STRING,
}, {
    sequelize,
    tableName: "tag"
});

module.exports = Tag;