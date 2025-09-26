FROM node:18-alpine

WORKDIR /app

RUN npm install -g prisma

RUN npm init -y && npm install prisma @prisma/client

RUN mkdir -p prisma

COPY schema.prisma /app/prisma/schema.prisma

EXPOSE 5555

ENV DATABASE_URL=""

CMD ["sh", "-c", "prisma db pull && prisma studio --browser none --port 5555 --hostname 0.0.0.0"]