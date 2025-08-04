# Stage-1 
FROM node:20-alpine AS builder

# Create a directory  and go to the directory 
WORKDIR /app

# Copy the package.json file to my current directory to install the necessary dependence  
COPY it-site-frontend/package*.json .

# Install the dependence
RUN npm install

# Copy other files to my current directory
COPY it-site-frontend/ .

# Build and optimize static file
RUN npm run build

# Stage-2
FROM nginx:latest

# Copy build
COPY --from=builder /app/dist /usr/share/nginx/html

# Copy custom nginx config
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]