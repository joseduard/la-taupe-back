const { Event, Establishment, Picture, Tag } = require('../models');

module.exports = {
  getAllEvents: async (req, res) => {
    try {
      const events = await Event.findAll({ include: 'establishment' });
      return res.json(events);
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  eventInfo: async (req, res) => {
    try {
      const event = await Event.findByPk(req.params.eventId, {
        include: ["tags","establishment"],
      });
      if (!event) return res.sendStatus(404);
      return res.json(event);
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  eventAdd: async (req, res) => {
    const errors = []; 
    try {
      const eventBody = req.body;
      eventBody.establishment_id = req.params.id;
      const tags = JSON.parse(eventBody.tags);
      console.log(eventBody.date);
      const eventPicture = req.file;
      console.log(eventPicture)
      if (eventBody.name === "") {
        errors.push(`Le titre de l'évènement est obligatoire.`);
      }
      if (eventBody.description === "") {
        errors.push(`La description de l'évènement est obligatoire.`);
      }
      if (eventBody.date === "") {
        errors.push(`La date de l'évènement est obligatoire.`);
      }
      if (errors.length > 0) {
        return res.status(400).json({ errors });
      }

      let picturePath = null;
      if(eventPicture !== 'undefined') picturePath = `http://localhost:3000/image/event/${eventPicture.filename}`;
      
      const newEvent = await Event.create({
        name: eventBody.name,
        description: eventBody.description,
        date: eventBody.date,
        establishment_id: eventBody.establishment_id,
        event_picture: picturePath,
      });
      
      const tagsArray = [];
      tags.map((tag) => tagsArray.push(tag.id));
      await newEvent.addTags(tagsArray);

      return res.status(201).json({ message: "L'évènement a été créé", id: req.params.id, eventBody: eventBody });
    } catch (error) {
      //console.trace(error);
      return res.status(500).json({
        error: "Une erreur est survenue lors de l'enregistrement",
      });
    }
  },

  updateEvent: async (req, res) => {
    const errors = [];
    try {
      const eventBody = req.body;
      eventBody.establishment_id = req.params.id;
      const tags = JSON.parse(eventBody.tags);
      console.log(eventBody.date);
      const eventPicture = req.file;
      console.log(eventPicture);
      if (eventBody.name === "") {
        errors.push(`Le titre de l'évènement est obligatoire.`);
      }
      if (eventBody.description === "") {
        errors.push(`La description de l'évènement est obligatoire.`);
      }
      if (eventBody.date === "") {
        errors.push(`La date de l'évènement est obligatoire.`);
      }
      if (errors.length > 0) {
        return res.status(400).json({ errors });
      }

      let picturePath = null;

      if(eventPicture !== 'undefined') picturePath = `http://localhost:3000/image/event/${eventPicture.filename}`;
      const event = await Event.findByPk(req.params.eventId);
      const eventSaved = await event.update({
        name: eventBody.name,
        description: eventBody.description,
        date: eventBody.date,
        establishment_id: eventBody.establishment_id,
        event_picture: picturePath,
      });

      const tagsArray = [];
      tags.map((tag) => tagsArray.push(tag.id));
      await eventSaved.addTags(tagsArray);
      
      return res.status(200).json({ message: "L'évènement a été modifié", id: req.params.id, eventBody: eventBody });
    } catch (error) {
      //console.trace(error);
      return res.status(500).json({
        error: "Une erreur est survenue lors de l'enregistrement",
      });
    }
  },

  deleteEvent: async (req, res) => {
    try {
      const event = await Event.findByPk(req.params.eventId);
      if (!event) return res.sendStatus(404);
      await Event.destroy({
        where: {
          id: req.params.eventId,
        },
      });
      res.json({ message: 'Cet évènement a été supprimé' });
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },
};
