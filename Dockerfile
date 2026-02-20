# Use the official NGINX Alpine image
FROM nginx:stable-alpine

# Copy the HTML file from your laptop into the container image
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start NGINX
CMD ["nginx", "-g", "daemon off;"]