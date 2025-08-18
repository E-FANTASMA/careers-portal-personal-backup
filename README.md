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

## Setup Steps

1. **Clone the repository** and ensure you have the following directories:
```bash
git clone --recurse-submodules https://github.com/Pan-AtlanticUniversity/careers-portal
```
2. **Create the `.env` file** (see example below).
3. **Add the nginx config file** (`nginx.conf`) if not present.
4. **Copy Dockerfiles** to the respective sub-directories:
    - `backend.dockerfile` → `./it-site-backend/Dockerfile`
    - `frontend.dockerfile` → `./it-site-frontend/Dockerfile`
5. **Set the API endpoint for the frontend** in `it-site-frontend/.env`:
    ```
    VITE_APP_SERVERURL="/api"
    ```
    Nginx will proxy API requests to the backend.
6. **Start the containers:**
    ```sh
    docker compose up -d
    ```

---

## Example Files

### Environment Variables (`.env`)
```
# Frontend
NGINX_PORT=80

# Backend
BACKEND_PORT=3000  # Match backend port in it-site-backend/.env

# MySQL
MYSQL_ROOT_PASSWORD=root
```

### Nginx Configuration (`nginx.conf`)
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
