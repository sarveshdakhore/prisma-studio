# Prisma Studio Docker

A Docker setup to run Prisma Studio for any database without needing a predefined schema.

## Usage

### Option 1: Using the run script (Recommended)

```bash
./run.sh "postgresql://user:password@localhost:5432/mydb"
```

### Option 2: Using docker-compose directly

```bash
DATABASE_URL="postgresql://user:password@localhost:5432/mydb" docker-compose up --build
```

### Option 3: Using Docker directly

```bash
docker build -t prisma-studio .
docker run -p 5555:5555 -e DATABASE_URL="postgresql://user:password@localhost:5432/mydb" prisma-studio
```

## Supported Databases

- PostgreSQL
- MySQL
- SQLite
- SQL Server
- MongoDB (requires updating the provider in the Dockerfile)

To use a different database provider, update the `provider` field in the Dockerfile's schema.prisma section.

## Access

Once running, Prisma Studio will be available at: http://localhost:5555

## How it works

1. The container starts with a minimal Prisma schema
2. Runs `prisma db pull` to introspect your database and generate the full schema
3. Launches Prisma Studio with the generated schema