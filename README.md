# IT Site Project

## Project Structure
```
it-site/
├── it-site-backend/
├── it-site-frontend/
├── backend.dockerfile
├── frontend.dockerfile
├── nginx.conf
└── README.md
```

## Environment Variables (`.env`)
```bash
# Frontend
NGINX_PORT=80

# Backend
BACKEND_PORT=3000  # Match backend port in it-site-backend/.env

# MySQL
MYSQL_ROOT_PASSWORD=root
```

## Nginx Configuration (`nginx.conf`)
```nginx
server {
  listen 80;

  location / {
    root /usr/share/nginx/html;
    index index.html;
    try_files $uri $uri/ /index.html;
  }

  location /api/ {
    proxy_pass http://server:3000/;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection 'upgrade';
    proxy_set_header Host $host;
    proxy_cache_bypass $http_upgrade;
  }
}
```

## Dockerfile Placement
- Copy `backend.dockerfile` to `./it-site-backend/Dockerfile`
- Copy `frontend.dockerfile` to `./it-site-frontend/Dockerfile`


## Frontend API Endpoint
Set the API endpoint in `it-site-frontend/.env` to:
```
VITE_APP_SERVERURL="/api"
```
Nginx will serve as a reverse proxy for API requests.

## Starting Containers
```sh
docker compose up -d
```