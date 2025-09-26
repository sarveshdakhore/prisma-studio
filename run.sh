#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: ./run.sh <DATABASE_URL>"
    echo "Example: ./run.sh postgresql://user:password@localhost:5432/mydb"
    exit 1
fi

export DATABASE_URL="$1"

echo "Starting Prisma Studio with database: $DATABASE_URL"
echo "Prisma Studio will be available at: http://localhost:5560"

docker-compose up --build