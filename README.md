# 🐳 Docker - Beginner to Advanced Guide

A complete guide to **Docker**, covering installation, images, containers, Dockerfiles, volumes, networks, Docker Compose, and essential Docker commands.

---

# 📖 What is Docker?

Docker is an open-source containerization platform that allows developers to package applications and their dependencies into lightweight, portable containers.

Containers ensure that applications run consistently across different environments, making deployment faster and more reliable.

---

# 🚀 Why Use Docker?

- 📦 Package applications with all dependencies
- ⚡ Fast deployment
- 🌍 Environment consistency
- 🔄 Easy scalability
- 💻 Platform independent
- ☁️ Cloud-ready
- 🤝 Simplifies CI/CD pipelines

---

# 🏗 Docker Architecture

```
+----------------------+
|    Docker Client     |
+----------+-----------+
           |
           v
+----------------------+
|    Docker Daemon     |
+----------+-----------+
           |
  -----------------------
  |         |           |
Images   Containers   Networks
```

---

# 📋 Prerequisites

- Docker Desktop (Windows/macOS)
- Docker Engine (Linux)

Verify installation:

```bash
docker --version
```

Example:

```text
Docker version 28.x.x
```

---

# 📦 Docker Images

List all images:

```bash
docker images
```

Pull an image:

```bash
docker pull nginx
```

Remove an image:

```bash
docker rmi nginx
```

---

# 📦 Docker Containers

Run a container:

```bash
docker run nginx
```

Run in detached mode:

```bash
docker run -d nginx
```

Run with port mapping:

```bash
docker run -d -p 8080:80 nginx
```

Assign a container name:

```bash
docker run -d --name my-nginx nginx
```

---

# 📋 View Containers

Running containers:

```bash
docker ps
```

All containers:

```bash
docker ps -a
```

---

# ▶️ Start & Stop Containers

Start:

```bash
docker start container_name
```

Stop:

```bash
docker stop container_name
```

Restart:

```bash
docker restart container_name
```

---

# ❌ Remove Containers

```bash
docker rm container_name
```

Force remove:

```bash
docker rm -f container_name
```

---

# 📄 Container Logs

```bash
docker logs container_name
```

Follow logs:

```bash
docker logs -f container_name
```

---

# 💻 Execute Commands Inside a Container

```bash
docker exec -it container_name bash
```

If Bash isn't available:

```bash
docker exec -it container_name sh
```

---

# 📂 Copy Files

Host → Container

```bash
docker cp file.txt container_name:/app/
```

Container → Host

```bash
docker cp container_name:/app/file.txt .
```

---

# 📝 Dockerfile

Example:

```Dockerfile
FROM node:20

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 3000

CMD ["npm","start"]
```

Build an image:

```bash
docker build -t my-app .
```

Run it:

```bash
docker run -d -p 3000:3000 my-app
```

---

# 📦 Docker Volumes

Create a volume:

```bash
docker volume create my-volume
```

List volumes:

```bash
docker volume ls
```

Mount a volume:

```bash
docker run -v my-volume:/data nginx
```

---

# 🌐 Docker Networks

List networks:

```bash
docker network ls
```

Create a network:

```bash
docker network create my-network
```

Run container on network:

```bash
docker run --network my-network nginx
```

---

# 🐙 Docker Compose

Example `docker-compose.yml`

```yaml
version: "3.9"

services:

  web:
    image: nginx
    ports:
      - "8080:80"

  database:
    image: mysql
    environment:
      MYSQL_ROOT_PASSWORD: password
```

Start services:

```bash
docker compose up
```

Detached mode:

```bash
docker compose up -d
```

Stop services:

```bash
docker compose down
```

---

# 🛠 Useful Docker Commands

| Command | Description |
|----------|-------------|
| `docker images` | List images |
| `docker pull image` | Download an image |
| `docker build -t app .` | Build image |
| `docker run image` | Run container |
| `docker ps` | Running containers |
| `docker ps -a` | All containers |
| `docker logs container` | View logs |
| `docker exec -it container bash` | Open shell |
| `docker stop container` | Stop container |
| `docker start container` | Start container |
| `docker restart container` | Restart container |
| `docker rm container` | Remove container |
| `docker rmi image` | Remove image |
| `docker volume ls` | List volumes |
| `docker network ls` | List networks |
| `docker compose up -d` | Start Compose services |
| `docker compose down` | Stop Compose services |

---

# 💡 Common Use Cases

- Microservices
- CI/CD Pipelines
- Web Applications
- Development Environments
- Testing
- Cloud Deployments
- DevOps Automation

---

# 🔒 Best Practices

- Use official base images whenever possible.
- Keep Docker images small.
- Use multi-stage builds.
- Avoid running containers as the root user.
- Store secrets securely instead of hardcoding them.
- Clean up unused images and containers regularly.

---

# 📚 Learning Resources

- Docker Documentation
- Docker Hub
- Docker Compose Documentation

---

# 🛠 Technologies Used

- Docker
- Docker Compose
- Linux
- Git
- GitHub

---

# 👨‍💻 Author

**Shubham Yadav**

- GitHub: https://github.com/Shub148
- LinkedIn: https://www.linkedin.com/in/shubham-yadav-61b974379/

---

# ⭐ Support

If you found this repository helpful, please consider giving it a ⭐ on GitHub.

---

# 📄 License

This project is licensed under the MIT License.
