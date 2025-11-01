const geolib = require('geolib');

module.exports = {
  distanceTo: (originLat, originLng, destinationLat, destinationLng) => {
    if (originLat && originLng && destinationLat && destinationLng) {
      const distance = geolib.getDistance(
        { latitude: originLat, longitude: originLng },
        { latitude: destinationLat, longitude: destinationLng }
      );
      console.log('distanceTo', distance);
      return distance;
    } else {
      console.log('distanceTo: error');
    }
  },
};

// Calcule les distance en metres