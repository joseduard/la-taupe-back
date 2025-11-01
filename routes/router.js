const express = require('express');
const router = express.Router();
/******Multer : upload d'image**********/
//!Comenta sta mierda
const path = require('path');
const multer = require('multer');
const storageEstablishmentsPicture = multer.diskStorage({
  destination: function (req, file, callback) {
    callback(null, './uploads/establishments/');
  },
  filename: function (req, file, cb) {
    cb(null, Date.now() + '.jpg');
  },
});
const storageEventsPicture = multer.diskStorage({
  destination: function (req, file, callback) {
    callback(null, './uploads/events/');
  },
  filename: function (req, file, cb) {
    cb(null, Date.now() + '.jpg');
  },
});
const uploadEstablishment = multer({ storage: storageEstablishmentsPicture });
const uploadEvent = multer({ storage: storageEventsPicture });
/*******************************************/

const authController = require('../app/controllers/authController');
const userController = require('../app/controllers/userController');
const establishmentController = require('../app/controllers/establishmentController');
const eventController = require('../app/controllers/eventController');
const tagController = require('../app/controllers/tagController');

router.get('/', (req, res) => {
  res.send('Bienvenue sur la Taupe');
  console.log('Coucou');
});

router.post('/auth', authController.getToken);

router.get('/test', authController.verifyToken, (req, res) => {
  res.sendStatus(200);
  console.log(req.user_id);
});

// ROUTES USER

router.get('/me', authController.verifyToken, userController.userInfo);
router.post('/me', userController.createUser);
router.patch('/me', authController.verifyToken, userController.updateUser);
router.delete('me', authController.verifyToken, userController.deleteUser);

// ROUTES ETABLISSEMENTS

router.get('/establishment', establishmentController.getAllEstablishments);

router.get('/establishment/:id', establishmentController.establishmentInfo);
router.post(
  '/establishment',
  authController.verifyToken,
  authController.verifyManager,
  uploadEstablishment.single('picture'),
  establishmentController.createEstablishment
);

router.post(
  '/search/establishment',
  establishmentController.searchEstablishment
);

router.post(
  // ROUTE PROVISOIRE POUR AJOUTER DES URL D'IMAGES AUX ESTABLISHMENTS
  '/establishment/:id/picturepath',
  establishmentController.addPicturePath
);

router.get('/image/:filename', (request, response) => {
  const { filename } = request.params;
  const dirname = path.resolve();
  const fullfilepath = path.join(dirname, 'uploads/establishments/' + filename);
  return response.sendFile(fullfilepath);
});

router.get('/image/event/:filename', (request, response) => {
  const { filename } = request.params;
  const dirname = path.resolve();
  const fullfilepath = path.join(dirname, 'uploads/events/' + filename);
  return response.sendFile(fullfilepath);
});

router.patch(
  '/establishment/:id',
  authController.verifyToken,
  authController.verifyOwner,
  uploadEstablishment.single('picture'),
  establishmentController.upDateEstablishment
);

router.delete(
  '/establishment/:id',
  authController.verifyToken,
  authController.verifyOwner,
  establishmentController.deleteEstablishment
);

// ROUTES EVENTS

router.get(
  '/establishment/:id/event',
  establishmentController.getEventsByEstablishment
);

router.get('/event', eventController.getAllEvents);

router.get('/establishment/:id/event/:eventId', eventController.eventInfo);

router.post(
  '/establishment/:id/event',
  authController.verifyToken,
  authController.verifyOwner,
  uploadEvent.single('event_picture'),
  eventController.eventAdd
);
router.patch(
  '/establishment/:id/event/:eventId',
  authController.verifyToken,
  authController.verifyOwner,
  uploadEvent.single('event_picture'),
  eventController.updateEvent
);
router.delete(
  '/establishment/:id/event/:eventId',
  authController.verifyToken,
  authController.verifyOwner,
  eventController.deleteEvent
);

// ROUTES TAGS

router.get('/tag', tagController.getAllTags);
router.post(
  '/tag',
  authController.verifyToken,
  authController.verifyAdmin,
  tagController.createTag
);
router.patch(
  '/tag/:id',
  authController.verifyToken,
  authController.verifyAdmin,
  tagController.updateTag
);
router.delete(
  '/tag/:id',
  authController.verifyToken,
  authController.verifyAdmin,
  tagController.deleteTag
);

// ROUTES FAVORITES
router.get(
  '/favorite/:id',
  authController.verifyToken,
  userController.addEstablishmentToFavorites
);

router.delete(
  '/favorite/:id',
  authController.verifyToken,
  userController.deleteEstablishmentToFavorites
);

module.exports = router;
