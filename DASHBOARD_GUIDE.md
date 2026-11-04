# Dashboard Guide

## Overview
Your portfolio now includes a professional admin dashboard to manage your content easily.

## Features

### 📊 Dashboard Overview
- **Stats Cards**: View total projects, messages, portfolio views, and growth metrics
- **Recent Messages**: Quick view of the latest contact form submissions
- **Real-time Data**: All data is fetched from your database

### 📁 Projects Management
- **Add Projects**: Create new projects with title, description, images, and technologies
- **Edit Projects**: Update existing project information
- **Delete Projects**: Remove projects you no longer want to showcase
- **Visual Cards**: See all your projects in a beautiful grid layout

### 💬 Messages Management
- **View All Messages**: See all contact form submissions in one place
- **Message Details**: View sender name, email, message content, and timestamp
- **Delete Messages**: Remove old or spam messages
- **Email Integration**: Reply directly from the dashboard

### ⚙️ Settings
- **Profile Settings**: Update your name, email, and bio
- **Portfolio Settings**: Customize your portfolio appearance
- **Account Management**: Manage your admin account

## Accessing the Dashboard

1. **From Portfolio**: Scroll to the footer and click "Admin Dashboard"
2. **Direct URL**: Navigate to `http://localhost:5173/dashboard`

## Dashboard Sections

### Overview Tab
- Quick stats about your portfolio
- Recent messages summary
- Performance metrics

### Projects Tab
- Grid view of all projects
- Add new project button
- Edit/Delete actions for each project

### Messages Tab
- List of all contact form submissions
- Delete unwanted messages
- Reply to messages via email

### Settings Tab
- Update your profile information
- Change portfolio settings
- Manage account preferences

## API Endpoints Used

The dashboard connects to your backend API:

- `GET /api/messages` - Fetch all messages
- `DELETE /api/messages/:id` - Delete a specific message
- `POST /api/contact` - Submit new contact form (from portfolio)

## Technologies Used

- **React Router** - Client-side routing
- **Framer Motion** - Smooth animations
- **TailwindCSS** - Modern UI styling
- **Express.js Backend** - API endpoints
- **SQLite/MySQL** - Database storage

## Future Enhancements

Possible features to add:
- Authentication system (login/logout)
- Project CRUD operations (Create, Read, Update, Delete)
- Analytics integration
- File upload for project images
- Blog post management
- Skills management
- Experience timeline editor

## Security Note

⚠️ **Important**: This dashboard is currently open to anyone who knows the URL. 
For production use, implement authentication:
- Add login page
- Use JWT tokens or sessions
- Protect dashboard routes
- Add admin user management

## Development

To run in development:
```bash
# Start backend server
cd server
npm start

# Start frontend (in another terminal)
cd ..
npm run dev
```

Then visit:
- Portfolio: `http://localhost:5173/`
- Dashboard: `http://localhost:5173/dashboard`

## Support

For questions or issues, check the main README.md or contact the developer.
