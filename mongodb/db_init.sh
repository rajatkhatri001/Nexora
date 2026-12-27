
#!/bin/bash
set -e

mongosh \
  --username "$MONGO_INITDB_ROOT_USERNAME" \
  --password "$MONGO_INITDB_ROOT_PASSWORD" \
  --authenticationDatabase admin \
  "$MONGO_INITDB_DATABASE" \
  --eval "
    db.createUser({
      user: '$MONGO_USERNAME',
      pwd: '$MONGO_PASSWORD',
      roles: [
        {
          role: 'readWrite',
          db: '$MONGO_INITDB_DATABASE'
        }
      ]
    });
  "
