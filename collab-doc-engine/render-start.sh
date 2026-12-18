#!/bin/sh
set -e
mkdir -p /data/db
mongod --dbpath /data/db --bind_ip 127.0.0.1 --port 27017 --fork --logpath /tmp/mongod.log
export MONGO_URI="mongodb://127.0.0.1:27017/collab-doc"
exec node src/index.js
