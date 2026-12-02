// Get a mongodb connection

var mongodb = require('mongodb'),
    connection;

module.exports = function(logger, gmeConfig) {
    if (!connection) {
        connection = mongodb.MongoClient.connect(gmeConfig.mongo.uri, gmeConfig.mongo.options)
            .then(client => {
                logger.debug('Connected to mongo!');
                return client.db();
            })
            .catch(err => {
                logger.error(`Could not connect to mongo: ${err}`);
                throw err;
            });
    }
    return connection;
};
