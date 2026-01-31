# TaskFlow - Modern To-Do List Application

A beautiful, full-stack to-do list application with a premium dark mode UI featuring glassmorphism effects and smooth animations.

## 🚀 Tech Stack

- **Frontend**: React + Vite (modern setup, fast dev server)
- **Backend**: Node.js with Express
- **Database**: SQLite
- **Architecture**: Monorepo

## 📁 Project Structure

```
Project 2/
├── backend/              # Node.js + Express API
│   ├── server.js        # Express server with RESTful API
│   ├── database.js      # SQLite database setup
│   ├── package.json     # Backend dependencies
│   └── todos.db         # SQLite database (created automatically)
├── frontend/            # React + Vite application
│   ├── src/
│   │   ├── App.jsx      # Main React component
│   │   ├── main.jsx     # React entry point
│   │   └── index.css    # Premium design system
│   ├── index.html       # HTML template
│   ├── vite.config.js   # Vite configuration
│   └── package.json     # Frontend dependencies
└── package.json         # Root package.json
```

## 🛠️ Setup Instructions

### Prerequisites

Make sure you have **Node.js** (v18 or higher) and **npm** installed:
- Download from: https://nodejs.org/
- Verify installation: `node --version` and `npm --version`

### Installation

1. **Install Backend Dependencies**
   ```bash
   cd backend
   npm install
   ```

2. **Install Frontend Dependencies**
   ```bash
   cd ../frontend
   npm install
   ```

## 🎯 Running the Application

You need to run both the backend and frontend servers:

### Option 1: Run in Separate Terminals

**Terminal 1 - Backend Server:**
```bash
cd backend
npm run dev
```
The backend API will run on `http://localhost:3000`

**Terminal 2 - Frontend Dev Server:**
```bash
cd frontend
npm run dev
```
The frontend will run on `http://localhost:5173`

### Option 2: Run from Root (if you have concurrently installed)

```bash
npm run dev
```

## 🎨 Features

### ✨ Premium UI Design
- **Dark Mode**: Beautiful dark theme with animated gradients
- **Glassmorphism**: Modern frosted glass effects
- **Smooth Animations**: Micro-animations for enhanced UX
- **Responsive Design**: Works perfectly on all devices

### 📋 Functionality
- ✅ Create new tasks
- ✅ Mark tasks as complete/incomplete
- ✅ Delete tasks
- ✅ Filter tasks (All, Active, Completed)
- ✅ Real-time statistics
- ✅ Persistent storage with SQLite

## 🔌 API Endpoints

- `GET /api/todos` - Fetch all todos
- `POST /api/todos` - Create new todo
  - Body: `{ "title": "Task title" }`
- `PUT /api/todos/:id` - Update todo completion status
  - Body: `{ "completed": true/false }`
- `DELETE /api/todos/:id` - Delete todo

## 🎯 Usage

1. Open your browser to `http://localhost:5173`
2. Type a task in the input field
3. Click "Add Task" or press Enter
4. Click on a task to toggle its completion status
5. Use filters to view All, Active, or Completed tasks
6. Hover over a task and click "Delete" to remove it
7. View statistics at the bottom

## 🎨 Design Highlights

- **Color Palette**: Vibrant gradients with purple and blue tones
- **Typography**: Inter font family for modern aesthetics
- **Animations**: Fade-in, slide-up, and scale effects
- **Interactive Elements**: Hover effects and smooth transitions
- **Custom Scrollbar**: Styled to match the theme

## 🔧 Development

### Backend Development
The backend uses:
- **Express**: Web framework
- **better-sqlite3**: Fast SQLite database
- **CORS**: Cross-origin resource sharing

### Frontend Development
The frontend uses:
- **React**: UI library
- **Vite**: Build tool and dev server
- **CSS Variables**: For consistent theming

## 📝 Notes

- The SQLite database (`todos.db`) is created automatically on first run
- All data persists between server restarts
- The frontend makes API calls to `http://localhost:3000`
- Hot module replacement (HMR) is enabled for fast development

## 🚀 Production Build

To build the frontend for production:
```bash
cd frontend
npm run build
```

The optimized files will be in `frontend/dist/`

---

**Enjoy organizing your tasks with TaskFlow! 🎉**
