# GlobeTrekker — Premium AI-Driven Travel Platform

GlobeTrekker is a state-of-the-art, professional travel booking and exploration platform. It features an AI-powered travel concierge, real-time community hub, and a curated selection of global destinations, stays, and professional transfers.

## 🚀 Key Features

- **AI Travel Concierge (TrekAI):** Deep planning and itinerary generation for any state or country using Llama 3.3.
- **Premium Booking Engine:** Hand-picked destinations, luxury stays, and airport transfers.
- **Explorer Hub:** Real-time social platform for global travelers.
- **Interactive Travelogue:** Private digital journal to log your global adventures.
- **Professional Aesthetics:** Modern, high-fidelity UI built with React and Tailwind CSS.

---

## 🛠️ Tech Stack

- **Frontend:** React, Lucide React (Icons), Tailwind CSS (Styling)
- **Backend:** Node.js, Express
- **Database:** SQLite3 (Local storage for messages and journals)
- **AI Engine:** Groq API (Llama 3.3 70B Model)

---

## 🏁 How to Run

Follow these steps to get the project running locally on your machine.

### 1. Prerequisites
- [Node.js](https://nodejs.org/) (v14 or later)
- npm (comes with Node.js)

### 2. Install Dependencies
Open your terminal in the project root directory and run:
```bash
npm install
```

### 3. Start the Backend Server
The backend handles the database and AI API calls.
```bash
node server.js
```
*The server will start running on `http://localhost:5000`.*

### 4. Start the Frontend Application
Open a **new** terminal window and run:
```bash
npm start
```
*Commonly, the app opens automatically at `http://localhost:3000`. If it asks to run on a different port, select `Yes`.*

---

## 📂 Project Structure

- `src/App.jsx` - The main application containing the Landing Page, Auth, and Dashboard.
- `server.js` - Express backend with SQLite integration.
- `safeway.db` - Local SQLite database file (created automatically).
- `public/` - Static assets and base HTML.

---

## 💡 Usage Tips

- **Sign In:** Use the "Join Now" or "Sign In" button on the landing page to access the main booking dashboard.
- **Search:** Use the search bar in the "Explore" tab to filter destinations and hotels.
- **AI Chat:** Go to the "TrekAI" tab to ask complex travel questions.

---

*Enjoy your journey with GlobeTrekker!*
