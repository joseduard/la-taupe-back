const { User } = require('../models');
const emailValidator = require('email-validator');
const bcrypt = require('bcrypt');
const saltRounds = 10;

module.exports = {
  userInfo: async (req, res) => {
    try {
      console.log(req.user_id);
      const user = await User.findByPk(req.user_id, {
        include: { all: true, nested: true },
      });
      return res.json({ user: user });
    } catch (error) {
      console.trace(error);
      return res.status(500).json({ error: error });
    }
  },

  createUser: async (req, res) => {
    const errors = [];
    try {
      const userData = req.body;
      //Validation des données
      let verifyEmailInDb = true;
      if (!emailValidator.validate(userData.email)) {
        errors.push(`Cet email est invalide.`);
        verifyEmailInDb = false;
      }
      // // ! A remettre pour la démo
      // if (userData.password != ""  && !userData.password.match(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/)) {
      //   errors.push(`Le mot de passe doit contenir au moins 1 lettre minuscule, 1 lettre majuscule, 1 chiffre, 1 caractère spécial et faire au moins 8 caractères.`);
      // }
      if (userData.password !== userData.passwordConfirm) {
        errors.push(`La confirmation du mot de passe est invalide`);
      }
      if (verifyEmailInDb) {
        const userFound = await User.findOne({
          where: {
            email: userData.email,
          },
        });
        if (userFound) {
          errors.push(`Cet email existe déjà.`);
        }
      }

      if (errors.length) {
        return res.status(400).json({ errors });
      }
      userData.password = bcrypt.hashSync(userData.password, saltRounds);
      const newUser = await User.create(userData);
      console.log(newUser);
      return res
        .status(201)
        .json({
          message:
            'Votre compte est désormais créé, vous pouvez vous connectez dès à présent ',
        });
    } catch (error) {
      console.error(error);
      return res
        .status(500)
        .send({ error: "Une erreur est survenue lors de l'enregistrement" });
    }
  },

  updateUser: async (req, res) => {
    try {
      const errors = [];
      const userData = req.body;
      console.log('userDATA', userData);
      const user = await User.findByPk(req.user_id);
      let verifyEmailInDb = true;
      if (!emailValidator.validate(userData.email)) {
        errors.push(`Cet email est invalide.`);
        verifyEmailInDb = true;
      }
      //! A remettre pour la démo
      // if (userData.password != ""  && !userData.password.match(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/)) {
      //   errors.push(`Le mot de passe doit contenir au moins 1 lettre minuscule, 1 lettre majuscule, 1 chiffre, 1 caractère spécial et faire au moins 8 caractères.`);
      // }
      if (userData.password !== userData.passwordConfirm) {
        errors.push(`La confirmation du mot de passe est invalide`);
      }
      if (verifyEmailInDb) {
        const userFound = await User.findOne({
          where: {
            email: userData.email,
          },
        });
        if (userFound && userFound.email !== userData.email) {
          errors.push(`Cet email existe déjà.`);
        }
      }
      console.log(errors);

      if (errors.length) {
        return res.status(400).json({ errors });
      }
      userData.password = bcrypt.hashSync(userData.password, saltRounds);
      const userSaved = await user.update(userData);
      res.json(userSaved);
    } catch (error) {
      console.trace(error);
      return res.status(500).json({ errors });
    }
  },

  deleteUser: async (req, res) => {
    try {
      const user = await User.findByPk(req.user_id);
      if (!user) return res.sendStatus(404);
      await user.destroy({
        where: {
          id: req.user_id,
        },
      });
      res.json({ message: 'Cet utilisateur a été supprimé' });
    } catch (error) {
      console.trace(error);
      return res
        .status(500)
        .json({ error: "Une erreur est survenue lors de l'enregistrement" });
    }
  },

  addEstablishmentToFavorites: async (req, res) => {
    try {
      const user = await User.findByPk(req.user_id);
      await user.addFavoritesEstablishments(req.params.id);
      res
        .status(200)
        .json({ message: "L'établissement a été ajouté aux favoris" });
    } catch (error) {
      return res
        .status(500)
        .json({ error: "Une erreur est survenue lors de l'enregistrement" });
    }
  },

  deleteEstablishmentToFavorites: async (req, res) => {
    try {
      const user = await User.findByPk(req.user_id);
      await user.removeFavoritesEstablishments(req.params.id);
      res
        .status(200)
        .json({ message: "L'établissement a été supprimé des favoris" });
    } catch (error) {
      return res
        .status(500)
        .json({ error: "Une erreur est survenue lors de l'enregistrement" });
    }
  },
};
