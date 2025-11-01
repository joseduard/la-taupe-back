const { Op } = require('sequelize');
const axios = require('axios');

const { Establishment, Event, Picture, Tag, User } = require('../models');
const { getAllTags } = require('./tagController');

const { distanceTo } = require('../utils/geo');
//!Comenter !!!
module.exports = {
  getAllEstablishments: async (req, res) => {
    try {
      const establishments = await Establishment.findAll({
        include: ['pictures', 'events', 'tags'],
      });

      if (req.query.lat && req.query.lng && req.query.distance) {
        console.log('RECHERCHE PAR DISTANCE');
        const originLat = parseFloat(req.query.lat);
        const originLng = parseFloat(req.query.lng);
        const maxDistance = parseFloat(req.query.distance);

        const filteredEstablishments = [];

        establishments.forEach((establishment) => {
          if (establishment.lat && establishment.lng) {
            const distance = distanceTo(
              originLat,
              originLng,
              establishment.lat,
              establishment.lng
            );
            if (distance <= maxDistance) {
              establishment.distance = distance;
              filteredEstablishments.push(establishment);
            }
          }
        });

        return res.json(
          filteredEstablishments.sort((a, b) => {
            return a.distance - b.distance;
          })
        );
      } else return res.json(establishments);
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  establishmentInfo: async (req, res, next) => {
    try {
      const establishment = await Establishment.findByPk(req.params.id, {
        include: [
          'pictures',
          'events',
          'tags',
          { model: User, as: 'favoritesUsers' },
        ],
      });

      establishment.favoritesUsers.dataValues =
        establishment.favoritesUsers.length;

      if (!establishment) return res.sendStatus(404);
      return res.json(establishment);
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  createEstablishment: async (req, res, next) => {
    const errors = [];
    try {
      const establishmentData = req.body;
      const tags = JSON.parse(establishmentData.tags);
      const establishmentPicture = req.file;
      let verifySiretInDb = true;

      if (!establishmentPicture) {
        errors.push(`Une photo de l'établissement est obligatoire.`);
      }
      if (establishmentData.name === '') {
        errors.push(`Le nom de l'établissement est obligatoire.`);
      }
      if (establishmentData.address === '') {
        errors.push(`L'adresse de l'établissement est obligatoire.`);
      }
      if (establishmentData.phone === '') {
        errors.push(
          `Le numéro de téléphone de l'établissement est obligatoire.`
        );
      }
      if (
        establishmentData.phone !== '' &&
        !establishmentData.phone.match(/^0[\d]{9}$/)
      ) {
        errors.push(`Le numéro de téléphone renseigné est invalide.`);
      }
      if (establishmentData.siret === '') {
        errors.push(`Le SIRET de l'établissement est obligatoire.`);
        verifySiretInDb = false;
      }
      if (
        establishmentData.siret !== '' &&
        !establishmentData.siret.match(/^\d{14}$/)
      ) {
        errors.push(`Le numéro de SIRET renseigné est invalide.`);
      }
      // else {
      //    const apiSireneCheck = await axios.get(`https://entreprise.data.gouv.fr/api/sirene/v3/etablissements/${establishmentData.siret}`)
      //    console.log('DATA', apiSireneCheck.status)
      // }

      if (establishmentData.email === '') {
        errors.push(`L'email de l'établissement est obligatoire.`);
      }
      if (
        establishmentData.email !== '' &&
        !establishmentData.email.match(/\b[\w\.-]+@[\w\.-]+\.\w{2,4}\b/)
      ) {
        errors.push(`L'email renseigné est invalide.`);
      }

      if (tags.length < 1) {
        errors.push(`Vous devez choisir au moins 1 type d'activité.`);
      }

      establishmentData.user_id = req.user_id;
      if (verifySiretInDb) {
        const establishmentExists = await Establishment.findOne({
          where: { siret: establishmentData.siret },
        });

        if (establishmentExists) {
          errors.push(`Cet établissement est déja enregistré.`);
        }
      }
      if (errors.length > 0) {
        return res.status(400).json({ errors });
      }
      const newEstablishment = await Establishment.create({
        name: establishmentData.name,
        address: establishmentData.address,
        phone: establishmentData.phone,
        siret: establishmentData.siret,
        email: establishmentData.email,
        description: establishmentData.description,
        website: establishmentData.website,
        user_id: establishmentData.user_id,
        lat: establishmentData.lat,
        lng: establishmentData.lng,
      });

      const tagsArray = [];
      tags.map((tag) => tagsArray.push(tag.id));
      await newEstablishment.addTags(tagsArray);

      const picture = {
        //! Remplacer le picture_path par: `/image/${establishmentPicture.filename}`
        picture_path: `http://localhost:3000/image/${establishmentPicture.filename}`,
        alt: establishmentPicture.originalname,
      };
      const newPicture = await Picture.create(picture);
      await newEstablishment.addPicture(newPicture);

      return res.status(201).json({ message: "L'établissement a été créé" });
    } catch (error) {
      console.trace(error);
      return res.status(500).json({
        error: "Une erreur est survenue lors de l'enregistrement",
      });
    }
  },

  upDateEstablishment: async (req, res) => {
    const errors = [];
    try {
      const establishmentData = req.body;
      // console.log(req.body);
      const establishment = await Establishment.findByPk(req.params.id);
      if (!establishment) return res.sendStatus(404);
      const tags = JSON.parse(establishmentData.tags);
      const establishmentPicture = req.file;
      // console.log(establishmentPicture, establishmentData);

      if (establishmentData.name === '') {
        errors.push(`Le nom de l'établissement est obligatoire.`);
      }
      if (establishmentData.address === '') {
        errors.push(`L'adresse de l'établissement est obligatoire.`);
      }
      if (establishmentData.phone === '') {
        errors.push(
          `Le numéro de téléphone de l'établissement est obligatoire.`
        );
      }
      if (
        establishmentData.phone !== '' &&
        !establishmentData.phone.match(/^0[\d]{9}$/)
      ) {
        errors.push(`Le numéro de téléphone renseigné est invalide.`);
      }
      if (establishmentData.email === '') {
        errors.push(`L'email de l'établissement est obligatoire.`);
      }
      if (
        establishmentData.email !== '' &&
        !establishmentData.email.match(/\b[\w\.-]+@[\w\.-]+\.\w{2,4}\b/)
      ) {
        errors.push(`L'email renseigné est invalide.`);
      }
      if (tags.length < 1) {
        errors.push(`Vous devez choisir au moins 1 type d'activité.`);
      }

      if (errors.length > 0) {
        return res.status(400).json({ errors });
      }

      const establishmentSaved = await establishment.update(establishmentData);
      // console.log(establishmentSaved)

      //Récupérer la liste des tags envoyé par la requete (A)
      //Récupérer la liste des tags de l'établissement courant(B)
      //Si un des tags (B) n'est pas dans (A) on le destroy
      //Puis on ajoute les autres tags
      const establishmentTags = await establishment.getTags();
      const tagToDelete = [];
      establishmentTags.map((establishmentTag) => {
        if (!tags.some((tag) => tag.id === establishmentTag.id)) {
          tagToDelete.push(establishmentTag);
        }
      });
      await establishment.removeTags(tagToDelete);

      const tagstoAdd = [];
      tags.map((tag) => tagstoAdd.push(tag.id));
      await establishment.addTags(tagstoAdd);

      if (establishmentPicture) {
        const picture = {
          //! Remplacer le picture_path par: `/image/${establishmentPicture.filename}`
          picture_path: `http://localhost:3000/image/${establishmentPicture.filename}`,
          alt: establishmentPicture.originalname,
        };
        const newPicture = await Picture.create(picture);
        await Picture.destroy({
          where: {
            establishment_id: req.params.id,
          },
        });
        await establishmentSaved.addPicture(newPicture);
      }

      return res.status(200).json({ message: "L'établissement a été modifié" });
    } catch (error) {
      console.trace(error);
      return res.status(500).json({
        error: "Une erreur est survenue lors de l'enregistrement",
      });
    }
  },

  deleteEstablishment: async (req, res) => {
    try {
      const establishment = await Establishment.findByPk(req.params.id);
      if (!establishment) return res.sendStatus(404);
      await Establishment.destroy({
        where: {
          id: req.params.id,
        },
      });
      return res.status(200).json({ message: 'Cet établissement a été supprimé' });
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  getEventsByEstablishment: async (req, res) => {
    try {
      const establishment = await Establishment.findByPk(req.params.id);
      if (!establishment) return res.sendStatus(404);
      const events = await Establishment.findByPk(req.params.id, {
        include: {
          model: Event,
          as: 'events',
        },
      });
      return res.json(events.events);
    } catch (error) {
      console.trace(error);
      return res.json({ error: error });
    }
  },

  searchEstablishment: async (req, res) => {
    try {
      const queryText = req.body.query;
      const queryType = req.body.type;
      let results = '';

      if (queryType === 'tag') {
        const byTagResult = await Establishment.findAll({
          attributes: ['id'],
          include: [
            'tags',
            {
              model: Tag,
              as: 'tags',
              where: {
                name: { [Op.iLike]: `%${queryText}%` },
              },
            },
          ],
        });

        const resultIds = [];
        byTagResult.forEach((result) => resultIds.push(result.id));

        const resultsWithags = await Establishment.findAll({
          where: { id: { [Op.in]: resultIds } },
          include: ['tags', 'pictures', 'events'],
        });
        results = resultsWithags;
      } else if (queryType === 'name') {
        const byNameResult = await Establishment.findAll({
          where: { name: { [Op.iLike]: `%${queryText}%` } },
          include: ['pictures', 'events', 'tags'],
        });
        results = byNameResult;
      } else if (queryType === 'address') {
        const byAddressResult = await Establishment.findAll({
          where: { address: { [Op.iLike]: `%${queryText}%` } },
          include: ['pictures', 'events', 'tags'],
        });
        results = byAddressResult;
      } else return;

      if (req.query.lat && req.query.lng && req.query.distance) {
        console.log('RECHERCHE PAR DISTANCE');
        const originLat = parseFloat(req.query.lat);
        const originLng = parseFloat(req.query.lng);
        const maxDistance = parseFloat(req.query.distance);

        const filteredEstablishments = [];

        results.forEach((establishment) => {
          if (establishment.lat && establishment.lng) {
            const distance = distanceTo(
              originLat,
              originLng,
              establishment.lat,
              establishment.lng
            );
            if (distance <= maxDistance) {
              establishment.distance = distance;
              filteredEstablishments.push(establishment);
            }
          }
        });

        return res.json(
          filteredEstablishments.sort((a, b) => {
            return a.distance - b.distance;
          })
        );
      } else {
        return res.json(results);
      }
    } catch (error) {
      console.trace(error);
      return res.json({ error });
    }
  },

  addPicturePath: async (req, res) => {
    const establishment = await Establishment.findByPk(req.params.id);
    const picture = {
      picture_path: req.body.picture_path,
      alt: 'test',
    };
    const newPicture = await Picture.create(picture);
    await establishment.addPicture(newPicture);
    console.log(establishment.getPictures());
  },
};
