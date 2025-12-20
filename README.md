# TEK Rush Management System

A comprehensive rush management system for TEK professional technology fraternity at the University of Michigan.

## Overview

TEK Rush streamlines the rush process by automating data collection, profile management, and decision-making workflows. The system includes three main interfaces:

- **Rushee Portal**: Application submission with profile creation and essay responses
- **Brother View**: Profile review with rating and commenting capabilities
- **Manager Dashboard**: Administrative controls, essay review, and decision-making tools

## Tech Stack

### Frontend
- React 19
- TypeScript
- Tailwind CSS v4
- React Router
- Axios

### Backend
- Node.js
- Express
- TypeScript
- PostgreSQL
- JWT Authentication

## Project Structure

```
tekrush/
├── client/                 # React frontend application
│   ├── src/
│   │   ├── components/    # Reusable UI components
│   │   ├── pages/         # Page components
│   │   │   ├── rushee/   # Rushee portal pages
│   │   │   ├── brother/  # Brother view pages
│   │   │   └── manager/  # Manager/admin pages
│   │   ├── hooks/         # Custom React hooks
│   │   ├── services/      # API service layer
│   │   ├── types/         # TypeScript type definitions
│   │   └── utils/         # Utility functions
│   └── package.json
│
├── server/                 # Express backend API
│   ├── src/
│   │   ├── controllers/   # Route handlers
│   │   ├── middleware/    # Express middleware (auth, validation)
│   │   ├── models/        # Database models
│   │   ├── routes/        # API routes
│   │   ├── services/      # Business logic
│   │   ├── types/         # TypeScript type definitions
│   │   └── utils/         # Utility functions
│   └── package.json
│
├── uploads/                # Local photo storage (gitignored)
├── database/              # SQL migrations and seed data
└── package.json           # Root workspace configuration
```

## Getting Started

### Prerequisites

- Node.js (v18 or higher)
- npm or yarn
- PostgreSQL (v14 or higher)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd tekrush
```

2. Install dependencies for both client and server:
```bash
npm run install:all
```

Or install individually:
```bash
# Install client dependencies
cd client && npm install

# Install server dependencies
cd ../server && npm install
```

3. Set up environment variables:

**Server** (`server/.env`):
```bash
cp server/.env.example server/.env
# Edit server/.env with your database credentials and JWT secret
```

**Client** (`client/.env`):
```bash
cp client/.env.example client/.env
# Edit if you need to change the API URL
```

4. Set up the PostgreSQL database:
```bash
# Create the database
createdb tekrush

# Run migrations (coming soon)
```

### Development

Run both client and server concurrently:
```bash
npm run dev
```

Or run them separately:
```bash
# Terminal 1 - Run client (port 5173)
npm run dev:client

# Terminal 2 - Run server (port 3000)
npm run dev:server
```

The client will be available at `http://localhost:5173` and the server at `http://localhost:3000`.

### Building for Production

Build both client and server:
```bash
npm run build
```

Or build individually:
```bash
npm run build:client
npm run build:server
```

## Key Features

### Rushee Portal
- UMich email authentication
- Profile creation with name, major, and photo
- Essay submission (visible only to managers)
- Information pages about TEK

### Brother View
- View all rushee profiles (name, major, photo only)
- Rate rushees with numerical scores
- Leave comments and feedback
- See other brothers' ratings and comments

### Manager Dashboard
- All brother view capabilities
- Access to essay responses
- User management (add/remove brothers, delete rushees)
- Decision tools for advancement (open → closed rush → bids)
- Hard reset functionality between rush cycles
- Data export capabilities

## User Roles

1. **Rushee**: Prospective members applying to TEK
2. **Brother**: Active members who review and rate applicants
3. **Manager**: Administrators with full system access

## Development Roadmap

- [ ] User authentication and authorization
- [ ] Database schema and migrations
- [ ] Rushee profile creation and management
- [ ] Photo upload and storage
- [ ] Brother rating and commenting system
- [ ] Manager dashboard and admin tools
- [ ] Essay submission and review
- [ ] Decision workflow (open/closed rush, bids)
- [ ] Hard reset functionality
- [ ] Data export features

## Contributing

This is a private project for TEK at the University of Michigan.

## License

Private - All rights reserved
