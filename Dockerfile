# Step 1: Choose a base image
# Explanation: This line tells Docker to start with a very small, pre-built image
# that already has an Nginx web server inside it. Nginx is a popular program
# that knows how to show web pages to people who visit your website.
# We use 'nginx:alpine' because 'alpine' means it's a very small version,
# which makes our final Docker image smaller and faster to download.
FROM nginx:alpine

# Step 2: Copy your website files into the image
# Explanation: This line takes all the files from your 'my-first-website' folder
# (like your index.html) and copies them into a specific location inside the
# Nginx web server's default folder within the Docker image.
# This is where Nginx expects to find the website content it needs to serve.
COPY . /usr/share/nginx/html

# Step 3: Expose the port (optional, but good practice)
# Explanation: This line tells Docker that the container will listen for
# incoming connections on port 80. Web servers usually use port 80 for
# standard web traffic (HTTP). While not strictly necessary for running,
# it helps others understand how your container communicates.
EXPOSE 80

# Step 4: Define the command to run when the container starts
# Explanation: This line specifies the command that will be executed when
# a container is launched from this image. For Nginx, the default command
# is usually to start the Nginx server in the foreground, which means it
# keeps running and serving your website.
CMD ["nginx", "-g", "daemon off;"]

