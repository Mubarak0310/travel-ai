# TECHNICAL APPENDIX: GlobeTrekker Project

This document provides a detailed breakdown of the technical implementation, security protocols, and architecture of the GlobeTrekker platform.

---

## 1. PROJECT FOLDER STRUCTURE
The project is organized into a client-server architecture. Below is the detailed explanation of each significant file and directory:

- **/project/**: The root directory containing the complete source code.
    - **/src/**: Contains the React frontend logic.
        - `App.jsx`: The main application orchestrator. It manages state for navigation, authentication, search, and AI interactions.
    - **/public/**: Static assets like the base `index.html` and icons.
    - **/screenshots/**: Visual documentation showing the actual application in different states (AI, Landing, Dashboard).
    - `server.js`: The Node.js production server using Express. It handles database connections and API routing.
    - `safeway.db`: The SQLite database production file where user messages and journals are persisted.
    - `package.json`: Manages project metadata, scripts, and production dependencies.

---

## 2. API ENDPOINTS (REST)
The backend provides a RESTful interface for data exchange:

### Messaging System
- **GET `/api/messages`**
    - **Description**: Retrieves all global messages from the `messages` table.
    - **Response**: Array of JSON objects containing `id`, `userName`, `text`, and `timestamp`.
- **POST `/api/messages`**
    - **Description**: Submits a new traveler status to the hub.
    - **Body**: `{ "userName": string, "text": string }`.

### Journaling System
- **POST `/api/journals`**
    - **Description**: Saves a private user reflection and timestamp.
    - **Body**: `{ "text": string }`.

### AI Integration (Proxied)
- **POST `https://api.groq.com/openai/v1/chat/completions`**
    - **Description**: Direct client-side integration with the Llama 3.3 model.
    - **System Prompt**: Elite travel concierge persona with expert knowledge.

---

## 3. THIRD-PARTY LIBRARIES
The project leverages several high-performance libraries:
1.  **React (v18.2.0)**: Main UI library.
2.  **Lucide-React**: Provides the premium vector icons used throughout the dashboard (Plane, Globe, Compass, etc.).
3.  **Express (v4.18.2)**: Fast, unopinionated web framework for Node.js.
4.  **SQLite3 (v5.1.6)**: Lightweight database driver for persistent storage.
5.  **CORS**: Ensures secure cross-origin communication between the frontend (Port 3000) and backend (Port 5000).
6.  **Body-Parser**: Middleware for parsing incoming request bodies.

---

## 4. SECURITY MECHANISMS
- **SQL Injection Prevention**: All database commands use parameterized queries (`?` placeholders). This prevents attackers from injecting malicious SQL code through user inputs.
- **CORS Policy**: Configured to restrict access only to the frontend application origin, preventing unauthorized external scripts from hitting the API.
- **State-Based Access Control**: Sensitive tabs like "Journals" and "Rides" are conditionally rendered only when a user is in the `app` view, following a successful (mock) authentication.
- **Input Filtering**: The AI system prompt explicitly defines the model's role to prevent "jailbreaking" or off-topic responses.

---

## 5. VERSION & DEPENDENCY DETAILS
- **Project Name**: Safeway (Internal Code) / GlobeTrekker
- **Version**: 1.0.0
- **Node Environment**: >= 14.x
- **Frontend Engine**: react-scripts 5.0.1
- **Styling**: Tailwind CSS JIT (Just-In-Time) compiler.

---
**Technical Appendix - 2026**
