const jwt = require('jsonwebtoken');
const bcrypt = require('bcrypt');
const saltRounds = 10;

const { User, Establishment } = require('../models');

module.exports = {
  getToken: async (req, res) => {
    try {
      const { email, password } = req.body;
      console.log(bcrypt.hashSync(password, saltRounds));

      const user = await User.findOne({
        where: { email: email },
      });

      if (user) {
        const validPassword = await bcrypt.compare(
          req.body.password,
          user.password
        );
        if (validPassword) {
          console.log('user connecté : ', user.dataValues);
          const token = jwt.sign({ id: user.id }, process.env.JWT_HASH, {
            expiresIn: 60 * 60 * 24,
          });
          console.log('token : ', token);
          user.token = token;
          await user.save();
          return res.json({ 
            token: token,
            userId: user.id });
        } else {
          return res
            .status(401)
            .json({ error: 'Email ou mot de passe invalide' });
        }
      } else {
        console.log('invalid email or password');
        return res
          .status(401)
          .json({ error: 'Email ou mot de passe invalide' });
      }
    } catch (error) {
      return res.status(401).json({
        error: 'Email ou mot de passe invalide',
      });
    }
  },

  verifyToken: async (req, res, next) => {
    const authHeader = req.headers['authorization'];
    const token = authHeader && authHeader.split(' ')[1];

    if (token == null) return res.sendStatus(401);

    jwt.verify(token, process.env.JWT_HASH, (error, tokenInfo) => {
      console.log(error);
      if (error) return res.sendStatus(403);
      req.user_id = tokenInfo.id;

      next();
    });
  },

  verifyManager: async (req, res, next) => {
    const user = await User.findByPk(req.user_id);
    if (user.role === 'manager') next();
    else return res.sendStatus(403);
  },

  verifyAdmin: async (req, res, next) => {
    const user = await User.findByPk(req.user_id);
    if (user.role === 'admin') next();
    else return res.sendStatus(403);
  },

  verifyOwner: async (req, res, next) => {
    const establishment = await Establishment.findByPk(req.params.id);
    if (establishment.user_id === req.user_id) next();
    else return res.sendStatus(403);
  },
};



// l'user se connecte, il envoie son login et son password
// le back vérifie si login + password ok
// si ok : le back génère un token avec jwt (un token c'est une string chiffrée qui en l'occurence contient l'id de l'user)
// ensuite, pour chaque requete, l'user enverra dans son GET, POST, PATCH... le token, pour que le back puisse savoir si l'user à le droit d'accéder à cette route 
// ET savoir de quel user il s'agit puisque le token contient l'ID de l'user chiffré.

// token fsdkjhfqskQJSHLKQSff42wd3254df3DDFDS3FSD5F4d3s5f4s

const tokenDéchiffré = {
id: 123456,
expiresIn : 654365436 //secondes
}