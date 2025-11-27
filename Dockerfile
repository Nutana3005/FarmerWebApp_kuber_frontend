# syntax=docker/dockerfile:1

FROM node:20-alpine AS build
WORKDIR /app

# Install git
RUN apk add --no-cache git

# Clone the repository - UPDATE THIS URL WITH YOUR GIT REPO
RUN git clone https://github.com/YOUR_USERNAME/S118_Docker_kuber_Frontend.git .

# Build argument for API URL
ARG VITE_API_BASE_URL=http://backend-service:8081/api
ENV VITE_API_BASE_URL=$VITE_API_BASE_URL

# Install dependencies and build
RUN npm ci
RUN npm run build

FROM nginx:1.27-alpine
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
