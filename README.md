# Transaction Management System

A full-stack web application for transaction management with user authentication, admin dashboard, and financial operations.

## Features

- User Registration & Authentication
- Admin Dashboard
- Transaction Management (Deposits, Withdrawals)
- Order Management
- Real-time Statistics
- Responsive Design

## Tech Stack

- **Frontend**: Node.js, Express.js, EJS Templates
- **Backend**: Node.js, Express.js, MySQL
- **Database**: MySQL 8.0
- **Authentication**: bcrypt, express-session
- **Deployment**: Docker, Render

## Local Development

### Prerequisites
- Node.js (v18+)
- Docker & Docker Compose
- MySQL (optional if using Docker)

### Setup

1. Clone the repository
```bash
git clone https://github.com/yourusername/transaction-management.git
cd transaction-management
```

2. Install dependencies
```bash
# Backend
cd Backend && npm install

# Frontend  
cd Frontend && npm install
```

3. Environment Variables
Copy `env.example` to `.env` and update the values:
```bash
cp env.example .env
```

4. Run with Docker
```bash
docker-compose up --build
```

5. Access the application
- Frontend: http://localhost:3000
- Backend Admin: http://localhost:4100
- Database: localhost:3310

## Production Deployment (Render)

### One-Click Deploy
[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy)

### Manual Deploy

1. Fork this repository
2. Create a new account on [Render.com](https://render.com)
3. Connect your GitHub account
4. Create new PostgreSQL database (or use external MySQL)
5. Deploy services using `render.yaml` configuration

### Environment Variables for Production

Set these in your Render dashboard:

```
NODE_ENV=production
DB_HOST=your-database-host
DB_PORT=3306
DB_USER=your-database-user  
DB_PASSWORD=your-database-password
DB_NAME=your-database-name
SESSION_SECRET=your-long-random-secret
FRONTEND_URL=https://your-frontend-domain.com
```

## Database Schema

- `signUp` - User registration data
- `users` - Admin users
- `deposits` - Deposit transactions
- `withdrawals` - Withdrawal transactions  
- `start_actions` - User actions/orders
- `settings` - Application settings

## API Endpoints

### Authentication
- `POST /login` - User login
- `POST /signup` - User registration
- `GET /logout` - User logout

### Admin
- `GET /dashboard` - Admin dashboard
- `POST /api/add-admin` - Create admin user

### Transactions
- `GET /deposits` - View deposits
- `POST /api/deposits` - Create deposit
- `GET /withdrawals` - View withdrawals
- `POST /api/withdrawals` - Create withdrawal

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is licensed under the ISC License.
