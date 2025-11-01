const User = require('./user');
const Establishment = require('./establishment');
const Event = require('./event');
const Picture = require('./picture');
const Rating = require('./rating');
const Tag = require('./tag');

User.hasMany(Establishment, {
  foreignKey: 'user_id',
  as: 'establishments',
});

User.hasMany(Rating, {
  foreignKey: 'user_id',
  as: 'ratings',
});

Establishment.hasMany(Event, {
  foreignKey: 'establishment_id',
  as: 'events',
});

Establishment.hasMany(Picture, {
  foreignKey: 'establishment_id',
  as: 'pictures',
});

Establishment.hasMany(Rating, {
  foreignKey: 'establishment_id',
  as: 'ratings',
});

Establishment.belongsTo(User, {
  foreignKey: 'user_id',
  as: 'user',
});

Event.belongsTo(Establishment, {
  foreignKey: 'establishment_id',
  as: 'establishment',
});

Picture.belongsTo(Establishment, {
  foreignKey: 'establishment_id',
  as: 'establishment',
});

Establishment.belongsToMany(Tag, {
  through: 'establishment_has_tag',
  foreignKey: 'establishment_id',
  otherKey: 'tag_id',
  as: 'tags',
});

Tag.belongsToMany(Establishment, {
  through: 'establishment_has_tag',
  foreignKey: 'tag_id',
  otherKey: 'establishment_id',
  as: 'establishments',
});

Event.belongsToMany(Tag, {
  through: 'event_has_tag',
  foreignKey: 'event_id',
  otherKey: 'tag_id',
  as: 'tags',
});

Tag.belongsToMany(Event, {
  through: 'event_has_tag',
  foreignKey: 'tag_id',
  otherKey: 'event_id',
  as: 'events',
});

User.belongsToMany(Establishment, {
  through: 'favorite',
  foreignKey: 'user_id',
  otherKey: 'establishment_id',
  as: 'favoritesEstablishments',
});

Establishment.belongsToMany(User, {
  through: 'favorite',
  foreignKey: 'establishment_id',
  otherKey: 'user_id',
  as: 'favoritesUsers',
});

module.exports = { User, Establishment, Event, Picture, Rating, Tag };
