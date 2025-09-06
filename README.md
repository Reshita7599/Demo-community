# Seismocore

A community platform for scientists and experts to share thoughts and research on seismic activities of planets, especially Mars.

## Features

- **Article Management**: Create, edit, delete, and view research articles
- **User Authentication**: Secure login/register system with JWT
- **Admin Panel**: Approve/reject articles and manage users
- **Search & Filter**: Find articles by keyword and category
- **Responsive Design**: Modern UI with TailwindCSS
- **Real-time Updates**: Live article status updates

## Tech Stack

### Backend
- Node.js with Express
- MongoDB with Mongoose
- JWT Authentication
- bcryptjs for password hashing
- Express Validator for input validation

### Frontend
- React 18
- React Router for navigation
- TailwindCSS for styling
- React Quill for rich text editing
- Axios for API calls
- React Toastify for notifications

## Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or MongoDB Atlas)
- npm or yarn

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd seismocore
   ```

2. **Install backend dependencies**
   ```bash
   npm install
   ```

3. **Install frontend dependencies**
   ```bash
   cd client
   npm install
   cd ..
   ```

4. **Environment Setup**
   ```bash
   cp env.example .env
   ```
   
   Update the `.env` file with your configuration:
   ```env
   NODE_ENV=development
   PORT=5000
   MONGODB_URI=mongodb://localhost:27017/seismocore
   JWT_SECRET=your_jwt_secret_key_here
   JWT_EXPIRE=7d
   ```

5. **Start the development servers**

   **Option 1: Run both servers separately**
   ```bash
   # Terminal 1 - Backend
   npm run dev
   
   # Terminal 2 - Frontend
   npm run client
   ```

   **Option 2: Run both servers with one command**
   ```bash
   npm run dev & npm run client
   ```

6. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user

### Articles
- `GET /api/articles` - Get all published articles
- `GET /api/articles/:id` - Get single article
- `POST /api/articles` - Create new article (protected)
- `PUT /api/articles/:id` - Update article (protected)
- `DELETE /api/articles/:id` - Delete article (protected)
- `PUT /api/articles/:id/like` - Like/unlike article (protected)
- `POST /api/articles/:id/comments` - Add comment (protected)

### Users
- `GET /api/users` - Get all users (admin only)
- `GET /api/users/:id` - Get single user
- `PUT /api/users/:id` - Update user profile
- `DELETE /api/users/:id` - Delete user (admin only)

### Admin
- `GET /api/admin/articles` - Get all articles for admin
- `PUT /api/admin/articles/:id/approve` - Approve article
- `PUT /api/admin/articles/:id/reject` - Reject article
- `DELETE /api/admin/articles/:id` - Delete article
- `GET /api/admin/stats` - Get dashboard statistics

## Deployment

### Heroku Deployment

1. **Create a Heroku app**
   ```bash
   heroku create your-app-name
   ```

2. **Set environment variables**
   ```bash
   heroku config:set NODE_ENV=production
   heroku config:set MONGODB_URI=your_mongodb_atlas_uri
   heroku config:set JWT_SECRET=your_jwt_secret
   heroku config:set JWT_EXPIRE=7d
   ```

3. **Deploy**
   ```bash
   git push heroku main
   ```

### Vercel Deployment (Frontend)

1. **Install Vercel CLI**
   ```bash
   npm i -g vercel
   ```

2. **Deploy from client directory**
   ```bash
   cd client
   vercel
   ```

3. **Set environment variables in Vercel dashboard**
   - `REACT_APP_API_URL` - Your backend API URL

### MongoDB Atlas Setup

1. Create a MongoDB Atlas account
2. Create a new cluster
3. Get your connection string
4. Update the `MONGODB_URI` in your environment variables

## Project Structure

```
seismocore/
├── client/                 # React frontend
│   ├── public/
│   ├── src/
│   │   ├── components/     # Reusable components
│   │   ├── context/        # React context
│   │   ├── pages/          # Page components
│   │   ├── utils/          # Utility functions
│   │   └── App.js
│   ├── package.json
│   └── tailwind.config.js
├── models/                 # MongoDB models
├── routes/                 # API routes
├── middleware/             # Custom middleware
├── server.js              # Express server
├── package.json
└── README.md
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

For support, email support@seismocore.com or create an issue in the repository.
