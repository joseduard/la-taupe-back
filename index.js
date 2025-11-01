require('dotenv').config();


// EXPRESS---------------------------------------------------------
const express = require('express');
const cors = require('cors');
const PORT = process.env.EXPRESS_PORT || 4000;
const app = express();
const router = require('./routes/router');

app.use(cors());

app.use(express.json());
app.use(router);
app.listen(PORT);
console.log(`Serveur lancé sur le port ${PORT}`);
// ----------------------------------------------------------------
