const Sequelize = require('sequelize');
const sequelize = require('../database');

class Event extends Sequelize.Model {

};

Event.init({
    name: Sequelize.STRING,
    date: Sequelize.DATE,
    description: Sequelize.STRING,
    event_picture: Sequelize.STRING,
}, {
    sequelize,
    tableName: "event"
});

module.exports = Event;