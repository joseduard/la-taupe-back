const Sequelize = require('sequelize');
const sequelize = require('../database');

class Rating extends Sequelize.Model {

};

Rating.init({
    content: Sequelize.STRING,
}, {
    sequelize,
    tableName: "rating"
});

module.exports = Rating;