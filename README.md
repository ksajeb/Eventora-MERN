
# Eventora | Event Management & Booking Platform

<p align="center">
  <img src="screenshots/homepage.png" alt="Eventora Homepage" width="100%"/>
</p>

<p align="center">
  <strong>Discover Events. Book Experiences. Manage Everything.</strong>
</p>

<p align="center">
  A full-stack event management platform built with the MERN stack and deployed using Docker, Docker Compose, Terraform and AWS EC2.
</p>

<p align="center">
  <a href="https://github.com/ksajeb/Eventora-MERN">
    <img src="https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github" alt="GitHub"/>
  </a>
  <img src="https://img.shields.io/badge/React-18-61DAFB?style=for-the-badge&logo=react&logoColor=black" alt="React"/>
  <img src="https://img.shields.io/badge/Node.js-Backend-339933?style=for-the-badge&logo=nodedotjs&logoColor=white" alt="Node.js"/>
  <img src="https://img.shields.io/badge/MongoDB-Atlas-47A248?style=for-the-badge&logo=mongodb&logoColor=white" alt="MongoDB"/>
  <img src="https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker"/>
  <img src="https://img.shields.io/badge/AWS-EC2-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white" alt="AWS"/>
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" alt="Terraform"/>
</p>

---

## 📌 About the Project

**Eventora** is a full-stack event management and booking application developed using the MERN stack.

It provides a platform where users can explore events, create accounts, verify their identity, and request bookings. Administrators can manage event listings and handle booking requests through administrative functionality.

Beyond application development, Eventora also demonstrates practical DevOps implementation. The frontend and backend are containerized separately using Docker, managed together using Docker Compose, and deployed on AWS EC2 infrastructure provisioned using Terraform.

### What makes this project interesting?

- Full-stack application with separate frontend and backend services.
- Authentication using JWT and OTP verification.
- Event and booking management.
- MongoDB Atlas cloud database integration.
- Multi-stage Docker builds.
- Docker Compose for multi-container deployment.
- Nginx for serving the production frontend.
- Terraform-based AWS EC2 infrastructure provisioning.

---

## 🖥️ Application Preview

### Homepage

<p align="center">
  <img src="screenshots/homepage.png" alt="Eventora Homepage" width="100%"/>
</p>

### Authentication

<table>
  <tr>
    <td width="50%">
      <p align="center"><strong>Login</strong></p>
      <img src="screenshots/login-page.png" alt="Login Page" width="100%"/>
    </td>
    <td width="50%">
      <p align="center"><strong>Registration</strong></p>
      <img src="screenshots/signup-page.png" alt="Signup Page" width="100%"/>
    </td>
  </tr>
</table>

### Event Discovery

<table>
  <tr>
    <td width="50%">
      <p align="center"><strong>Events – View 1</strong></p>
      <img src="screenshots/events-page1.png" alt="Events Page 1" width="100%"/>
    </td>
    <td width="50%">
      <p align="center"><strong>Events – View 2</strong></p>
      <img src="screenshots/events-page2.png" alt="Events Page 2" width="100%"/>
    </td>
  </tr>
</table>

### User Dashboard

<p align="center">
  <img src="screenshots/dashboard-page.png" alt="Eventora Dashboard" width="100%"/>
</p>

### DevOps & Cloud Deployment

<table>
  <tr>
    <td width="50%">
      <p align="center"><strong>Docker Containers</strong></p>
      <img src="screenshots/docker-containers.png" alt="Docker Containers" width="100%"/>
    </td>
    <td width="50%">
      <p align="center"><strong>AWS EC2 Deployment</strong></p>
      <img src="screenshots/ec2-deployment.png" alt="EC2 Deployment" width="100%"/>
    </td>
  </tr>
</table>

---

## 🛠️ Technology Stack

| Layer | Technologies |
|---|---|
| Frontend | React.js 18, Vite, React Router |
| Styling | Tailwind CSS |
| HTTP Requests | Axios |
| Backend | Node.js, Express.js |
| Database | MongoDB Atlas, Mongoose |
| Authentication | JWT, bcryptjs, OTP verification |
| Email | Nodemailer |
| Containerization | Docker |
| Container Management | Docker Compose |
| Web Server | Nginx |
| Infrastructure as Code | Terraform |
| Cloud Infrastructure | AWS EC2 |
| Operating System | Ubuntu Linux |
| API Testing | Postman |
| Version Control | Git and GitHub |

---

## 🏛️ Architecture

Eventora follows a two-service application architecture.

1. **Frontend container:** React application built using Vite and served through Nginx.
2. **Backend container:** Node.js and Express.js application exposing REST APIs.
3. **Database:** MongoDB Atlas provides cloud database storage.
4. **Email service:** Nodemailer handles email-related functionality.
5. **Infrastructure:** Terraform provisions the AWS EC2 instance and its Security Group.

### Application Architecture

```mermaid
flowchart TD
    A[User / Browser] --> B[AWS EC2 Instance]

    subgraph APP["Docker Compose Application"]
        C[Frontend Container]
        D[Backend Container]

        C --> E[Nginx]
        E --> F[React Application]

        D --> G[Node.js + Express API]
    end

    F --> G
    G --> H[(MongoDB Atlas)]
    G --> I[Nodemailer / Gmail]

    J[Terraform] --> B
    K[Docker Compose] --> C
    K --> D
```

### Container Configuration

| Service | Container Name | Internal Port | Host Port |
|---|---|---:|---:|
| Frontend | `eventora-frontend` | 80 | 3000 |
| Backend | `eventora-backend` | 5000 | 5000 |

Both containers are attached to a custom Docker bridge network:

```yaml
eventora-ntw:
  driver: bridge
```

MongoDB runs on MongoDB Atlas and is not a Docker Compose service.

---

## 📊 Project Documentation & Diagrams

### Data Flow Diagram

<p align="center">
  <img src="dfd.png" alt="Eventora Data Flow Diagram" width="90%"/>
</p>

### Application Flowchart

<p align="center">
  <img src="fc.png" alt="Eventora Application Flowchart" width="90%"/>
</p>

---

## 📁 Repository Structure

```text
Eventora-MERN/
│
├── client/                         # React frontend
│   ├── Dockerfile
│   ├── package.json
│   └── src/
│       ├── components/
│       ├── pages/
│       └── App.jsx
│
├── server/                         # Node.js backend
│   ├── Dockerfile
│   ├── .env.example
│   ├── package.json
│   ├── server.js
│   ├── controllers/
│   ├── middleware/
│   ├── models/
│   └── routes/
│
├── terraform/                      # AWS infrastructure
│   ├── main.tf
│   ├── provider.tf
│   └── variables.tf
│
├── screenshots/                    # Application screenshots
│   ├── dashboard-page.png
│   ├── docker-containers.png
│   ├── ec2-deployment.png
│   ├── events-page1.png
│   ├── events-page2.png
│   ├── homepage.png
│   ├── login-page.png
│   └── signup-page.png
│
├── .gitignore
├── Eventora_Postman_Collection.json
├── README.md
├── SETUP_GUIDE.md
├── dfd.png
├── docker-compose.yaml
├── fc.png
└── package.json
```

---

# 🚀 Getting Started

You can run Eventora locally using Node.js or deploy it using Docker Compose.

## 1. Prerequisites

Install the following tools:

- Node.js and npm
- Git
- Docker Engine
- Docker Compose
- MongoDB Atlas account
- AWS account (for cloud deployment)
- Terraform (for infrastructure provisioning)
- Postman (for API testing)

## 2. Clone the Repository

```bash
git clone https://github.com/ksajeb/Eventora-MERN.git

cd Eventora-MERN
```

## 3. Install Dependencies

Install root dependencies:

```bash
npm install
```

Install frontend and backend dependencies:

```bash
npm run install:all
```

The root package scripts use `concurrently` to run the frontend and backend together.

## 4. Configure Environment Variables

Create the backend environment file:

```bash
cp server/.env.example server/.env
```

Edit the file:

```bash
nano server/.env
```

Configure the following values:

```env
MONGO_URI=mongodb+srv://USERNAME:PASSWORD@YOUR_CLUSTER.mongodb.net/eventora

JWT_SECRET=your_secure_jwt_secret

EMAIL_USER=your_email@gmail.com

EMAIL_PASS=your_gmail_app_password

PORT=5000
```

### Environment Variables

| Variable | Description |
|---|---|
| `MONGO_URI` | MongoDB Atlas connection string |
| `JWT_SECRET` | JWT authentication secret |
| `EMAIL_USER` | Gmail account for sending emails |
| `EMAIL_PASS` | Gmail App Password |
| `PORT` | Backend server port |

**Important:** Configure MongoDB Atlas database credentials and network access. For Gmail, use an App Password where supported. Never upload your actual `.env` file or credentials to GitHub.

For detailed instructions, refer to [SETUP_GUIDE.md](SETUP_GUIDE.md).

## 5. Run Locally

Start the frontend and backend together:

```bash
npm run dev
```

The root script starts:

- Backend using `nodemon`.
- Frontend using Vite.

| Service | Local Address |
|---|---|
| Frontend | http://localhost:5173 |
| Backend | http://localhost:5000 |

---

# 🐳 Docker Deployment

Eventora uses separate Dockerfiles for the frontend and backend.

### Frontend – Multi-Stage Docker Build

The frontend Dockerfile uses three stages:

| Stage | Purpose |
|---|---|
| Dependencies | Install npm dependencies |
| Build | Generate the production React build using Vite |
| Runtime | Serve the production build using Nginx Alpine |

The final image does not need the Node.js build environment.

### Backend – Multi-Stage Docker Build

The backend Dockerfile uses two stages:

| Stage | Purpose |
|---|---|
| Dependencies | Install production npm dependencies |
| Runtime | Copy dependencies and application files and start the Express server |

The backend starts with:

```bash
npm start
```

### Run with Docker Compose

Make sure `server/.env` has been configured before starting the containers.

**Step 1 – Build Images**

```bash
docker compose build
```

**Step 2 – Start Containers**

```bash
docker compose up -d
```

Alternatively, build and start together:

```bash
docker compose up -d --build
```

**Step 3 – Verify Containers**

```bash
docker ps
```

**Step 4 – View Logs**

Frontend:

```bash
docker compose logs -f frontend
```

Backend:

```bash
docker compose logs -f backend
```

**Step 5 – Access the Application**

```text
http://localhost:3000
```

**Step 6 – Stop Containers**

```bash
docker compose down
```

---

# ☁️ AWS EC2 Deployment with Terraform

Terraform is used to provision the AWS infrastructure for Eventora.

### Infrastructure Configuration

The current Terraform variables define these defaults:

| Configuration | Default |
|---|---|
| AWS Region | `ap-south-1` |
| EC2 AMI | `ami-02254f23edf01d2b6` |
| Instance Type | `t2.micro` |
| Key Pair | `devops-key` |
| SSH CIDR | `0.0.0.0/0` |

The AMI and key pair must exist and be appropriate for your AWS region and account.

### Step 1 – Navigate to Terraform

```bash
cd terraform
```

### Step 2 – Initialize Terraform

```bash
terraform init
```

### Step 3 – Validate Configuration

```bash
terraform validate
```

### Step 4 – Review the Execution Plan

```bash
terraform plan
```

### Step 5 – Provision AWS Resources

```bash
terraform apply
```

Review the proposed changes and enter `yes` when prompted.

### Step 6 – Connect to EC2

Use your EC2 public IPv4 address and private key:

```bash
ssh -i devops-key.pem ubuntu@YOUR_EC2_PUBLIC_IP
```

### Step 7 – Install Docker

Install Docker Engine and the Docker Compose plugin on the Ubuntu instance by following the official documentation:

https://docs.docker.com/engine/install/ubuntu/

Verify:

```bash
docker --version

docker compose version
```

### Step 8 – Clone Eventora

```bash
git clone https://github.com/ksajeb/Eventora-MERN.git

cd Eventora-MERN
```

### Step 9 – Configure Environment Variables

```bash
nano server/.env
```

Add the required MongoDB Atlas, JWT and email configuration.

### Step 10 – Deploy the Application

```bash
docker compose up -d --build
```

### Step 11 – Verify Deployment

```bash
docker ps

docker compose logs -f
```

### Step 12 – Open Eventora

```text
http://YOUR_EC2_PUBLIC_IP:3000
```

### Step 13 – Destroy Infrastructure

When you no longer need the infrastructure:

```bash
terraform destroy
```

Review the resources and confirm the operation.

**AWS Security Note:** The current Terraform Security Group permits inbound traffic on ports 3000 and 5000 from `0.0.0.0/0`. The default SSH CIDR also permits access from anywhere. Restrict SSH to your own IP and avoid exposing the backend publicly unless it is required. Configure MongoDB Atlas Network Access to permit the EC2 instance to connect.

---

# 🔌 Backend API Reference

The Express backend exposes three main route groups.

### Authentication

Base URL:

```text
/api/auth
```

| HTTP Method | Endpoint | Description |
|---|---|---|
| POST | `/register` | Register a user |
| POST | `/login` | Authenticate a user |
| POST | `/verify-otp` | Verify registration OTP |

### Events

Base URL:

```text
/api/events
```

| HTTP Method | Endpoint | Description |
|---|---|---|
| GET | `/` | Get all events |
| GET | `/:id` | Get event details |
| POST | `/` | Create an event (admin) |
| PUT | `/:id` | Update an event (admin) |
| DELETE | `/:id` | Delete an event (admin) |

### Bookings

Base URL:

```text
/api/bookings
```

| HTTP Method | Endpoint | Description |
|---|---|---|
| POST | `/send-otp` | Send booking OTP |
| POST | `/` | Create booking request |
| PUT | `/:id/confirm` | Confirm booking (admin) |
| GET | `/my` | Get authenticated user's bookings |
| DELETE | `/:id` | Cancel booking |

Protected routes require authentication. Administrative operations also require admin authorization.

---

# 🧪 API Testing with Postman

The repository includes:

**`Eventora_Postman_Collection.json`**

Import this collection into Postman to test the backend APIs.

### Suggested Testing Workflow

1. Register a new user.
2. Verify the registration OTP.
3. Log in and obtain an authentication token.
4. Create an event using an admin account.
5. Request a booking OTP.
6. Verify the OTP and submit a booking request.
7. Confirm the booking using the admin account.
8. Test booking cancellation.

The collection includes request scripts and the workflow documented in `SETUP_GUIDE.md`.

---

# 🗄️ Database Models

The application uses Mongoose models for its primary entities.

| Model | Main Fields |
|---|---|
| User | Name, email, password, role, verification status |
| Event | Title, description, date, location, category, seats, price |
| Booking | User ID, event ID, status, payment status, amount, booking date |

Booking statuses include `pending`, `confirmed` and `cancelled`.

Payment statuses include `paid` and `not_paid`.

---

# 🔐 Security & Deployment Considerations

- Keep credentials in environment variables.
- Never commit `.env` files.
- Use strong JWT secrets.
- Use Gmail App Passwords where supported.
- Restrict SSH access to trusted IP addresses.
- Avoid exposing internal backend services publicly.
- Configure MongoDB Atlas network access carefully.
- Review AWS Security Group rules before deployment.

---

# 🎓 What I Learned

This project helped me connect full-stack development with practical DevOps engineering.

**Application Development**
- Understanding frontend and backend communication.
- Working with REST APIs.
- Implementing authentication and authorization.
- Integrating MongoDB Atlas.

**Docker & Containerization**
- Writing Dockerfiles.
- Creating multi-stage Docker builds.
- Building and managing container images.
- Running multiple services with Docker Compose.
- Configuring Docker bridge networking.
- Serving a React production build using Nginx.

**AWS & Infrastructure as Code**
- Provisioning EC2 infrastructure using Terraform.
- Configuring AWS Security Groups.
- Connecting to Ubuntu EC2 instances using SSH.
- Deploying Dockerized applications on AWS.
- Troubleshooting cloud networking and database connectivity.

---

## 📚 Additional Resources

| Resource | Link |
|---|---|
| Source Code | [GitHub Repository](https://github.com/ksajeb/Eventora-MERN) |
| Setup Instructions | [SETUP_GUIDE.md](SETUP_GUIDE.md) |
| Postman Collection | [Eventora_Postman_Collection.json](Eventora_Postman_Collection.json) |
| Docker Compose | [docker-compose.yaml](docker-compose.yaml) |
| Terraform Configuration | [terraform/](terraform/) |
| Application Screenshots | [screenshots/](screenshots/) |

---

## 👨‍💻 Author

**Sajeb Khan**

Computer Science Graduate | Aspiring Cloud & DevOps Engineer

- GitHub: [@ksajeb](https://github.com/ksajeb)

---

<p align="center">
  <strong>Eventora – Bringing Events and Technology Together.</strong>
  <br/>
  Built with the MERN Stack | Docker | Terraform | AWS
</p>

<p align="center">
  ⭐ If you find this project useful, consider giving the repository a star!
</p>
