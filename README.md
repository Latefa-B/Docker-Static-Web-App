# Step-by-step Guide to Dockerizing a Simple Website
Dockerizing a Simple Website involves deploying the Website and its dependencies into a container. This concept of containerization using Docker implicates creating a Dockerfile, building a Docker image, and running the application as a Docker container. It provides several benefits, including : isolation, portability, increased efficiency, an easier scaling and consistency across different environments. 

This comprehensive step-by-step guide walks you through the process of Dockerizing a Simple Website on AWS using Docker and Nginx Webserver. In this lab,  we will explore the foundational steps of containerizing a simple static website, using services like : AWS, Docker, Nginx, The aim of this project is to : 
- Learn how to package a simple website into a lightweight, portable container that can run consistently across any environment. 
- Get familiar with key Docker concepts such as Dockerfiles, images, containers, and port mapping. 
- Understand how containerization simplifies application deployment and improves scalability and reproducibility. 

## Prerequisites 
In order to proceed, we need to make sure beforehand to : 
- Have Docker installed. 
- Run docker run hello-world command, to check that the installation is done correctly.
<img width="644" height="472" alt="0" src="https://github.com/user-attachments/assets/c0c7bde4-0db6-45c2-a0bc-ca37fb5d8cca" />


## Step-by-Step Instructions 

### Step 1 : Create Your Simple Website Files
Before deploying the application, we need to create a basic html file for the website. This file will contain the content that the public will see when they visit your website. To complete Step 1, follow the instructions below : 
- Create a new folder on your computer named my-first-website.
- Inside my-first-website, create a new file named index.html.
- Open index.html with a text editor.
- Copy and paste the following content into index.html:
<img width="602" height="485" alt="1" src="https://github.com/user-attachments/assets/cc9c0b03-f5cd-4a4e-b7c7-253b04435695" />

### Step 2 : Create a Dockerfile
The Dockerfile is a set of instructions that Docker uses to build your image. It tells Docker what steps to take to prepare your website inside the container. To complete Step 2, follow the instructions below : 
- In the same my-first-website folder, create a new file named Dockerfile with no extension.
- Open Dockerfile with your text editor.
- Copy and paste the following content into Dockerfile.
- Save the Dockerfile. Check your my-first-website folder, it should now contain two files: index.html and Dockerfile.
<img width="640" height="485" alt="2" src="https://github.com/user-attachments/assets/4ff0efb3-3988-4da2-99db-2ca4494e9551" />

### Step 3: Build Your Docker Image
Now that you have your Dockerfile and your website files, build your Docker image. To complete Step 3, follow the instructions below : 
- Open your terminal, get inside my-first-website folder using the command line : cd my-first-website.
- Run the following command to build your Docker image: docker build -t my-web-app .
<img width="1186" height="502" alt="3" src="https://github.com/user-attachments/assets/0ac525eb-ef05-45fe-927f-a214f675b7db" />

- This command tells Docker to read the Dockerfile and create a reusable image. Here is a breakdown of the command : 
**docker build** : This is the command to tell Docker to build an image.
**-t my-web-app** : This part gives a name (a "tag") to your image. We're calling it my-web-app. You can choose any name you like, it is recommended to use a descriptive name.
**.** : The dot at the end tells Docker to look for the Dockerfile in the current folder you are in.

**Expected output** : When you run the command, you can expect this output : Docker downloads the base Nginx image and copies your files. If everything goes well, you'll see "Successfully built..." at the end.

- Check if your image was built successfully and list all your Docker images using the command line : docker images. You should see my-web-app listed in the output.
<img width="984" height="70" alt="4" src="https://github.com/user-attachments/assets/738e6805-75fa-4920-92ae-10dae9838d23" />

### Step 4: Run Your Docker Container
Now that you have built your Docker image, let’s run it ! When you run an image, it becomes a "container." You can run many containers from the same image. We will also tell Docker to connect a port on your computer to the port inside the container so you can access the website from your web browser. To complete Step 4, follow the instructions below : 

- Run the following command in your terminal: docker run -d -p 8080:80 --name my-running-website my-web-app
<img width="1061" height="117" alt="5" src="https://github.com/user-attachments/assets/a550fbe3-85ba-47a6-81a4-cafddbe17b71" />

- Here is a breakdown of the command : 
**docker run** : this command tells Docker to start a new container. 
**-d** : This means "detached mode." It tells Docker to run the container in the background so you can continue using your terminal.
**-p 8080:80** : This is the port mapping. 8080: This is the port on your computer that you will use to access the website. 80: This is the port inside the container where the Nginx web server is listening (as we defined in the Dockerfile). So, this part means: "Connect port 8080 on my computer to port 80 inside the container."
**-name my-running-websit**e : This gives a descriptive name to your running container. This makes it easier to refer to later (e.g., to stop or remove it).
**my-web-app** : This is the name of the Docker image you want to run (the one you built in Step 3).

**expected output** : Docker will output a long string of characters (the container ID), indicating that the container has started.

- To check if your container is running, run in your  command line : docker ps. You should see my-running-website listed with its status as "Up...". you can also curl the application using the command : curl localhost:8080
<img width="592" height="436" alt="6" src="https://github.com/user-attachments/assets/222f572d-2298-4aac-a9ae-f69125bb5f43" />


- If you are deploying your website from an AWS EC2 instance, before trying to access it from the browser, make sure that the security groups of your working instance are properly configured to allow inbound traffic. To configure the security group : 
- On your AWS Console, Go to EC2 Dashboard -> Select your workstation (EC2 instance) -> Go to Security -> Select the security group related to it -> Click on Edit Inbound rules -> Add rules : 
**HTTP Traffic on port 80 from anywhere**
**TCP Custom Traffic on port 8080 from anywhere**
- Then, Click save rules.
<img width="1407" height="604" alt="7" src="https://github.com/user-attachments/assets/1440ccf4-9fee-40bf-a3ab-d1d00005642f" />

### Step 5: Access Your Website
Your website is now running inside a Docker container, and you've mapped port 8080 on your computer to the container's web server. Now you can open your web browser and check your website! To complete Step 5, follow the instructions below : 
- Open your web browser, In the address bar, type:  <http://localhost:8080> or <http://EC2-Public-IP:8080> if you have deployed your website on AWS Cloud.
- Press Enter. You should expect this output : "Hello from Docker!" website! Congratulations, you've successfully Dockerized and run your first website! 🎉
<img width="1325" height="423" alt="8" src="https://github.com/user-attachments/assets/af6d95eb-99bf-4d5e-9a7a-6834262ec8e1" />

### Step 6 : Clean Up 
When you are finished with a container, it's good practice to stop and remove it, and remove the image if you don't need it anymore. This helps keep your computer clean and frees up resources. To complete Step 6, follow the instructions below : 
- Stop the running container using the command : docker stop my-running-website
- Remove the stopped container using the command : docker rm my-running-website
- Remove the Docker image (only if you don't need it anymore) using the command : docker rmi my-web-app
<img width="685" height="239" alt="9" src="https://github.com/user-attachments/assets/0eaa0124-c511-4af5-8937-c5a12db811ea" />


### Summary
This breakdown provides a step-by-step guide to Dockerize a Simple Website on AWS using Docker and Nginx Webserver. By completing this lab, we had an overview of how to package a simple website into a container that can run consistently across any environment: From creating a Dockerfile, to building a Docker image from it, and running the Docker image as a container to finally, accessing the website from a web browser.

We, also, had an overview on how containerization simplifies and automates the process of deploying an Application or a Website, how it improves scalability, portability and efficiency, but also enhances isolation, consistency and reproducibility. This approach makes Docker a powerful tool for containerizing modern Applications and more complex ones for a fast, reliable and consistent deployment.

