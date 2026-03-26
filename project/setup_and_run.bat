@echo off
SETLOCAL EnableDelayedExpansion

echo ==========================================
echo    LadyPath One-Step System Setup
echo ==========================================

:: 1. Cleanup old broken environment
if exist "server.js" del /f /q "server.js"
if exist "package.json" del /f /q "package.json"
if exist "src" rd /s /q "src"
if exist "public" rd /s /q "public"
if exist "ladypath.db" del /f /q "ladypath.db"

:: 2. Create Fresh Folders
mkdir src
mkdir public

:: 3. Generate package.json
echo Generating package.json...
echo {> package.json
echo   "name": "ladypath",>> package.json
echo   "version": "1.0.0",>> package.json
echo   "private": true,>> package.json
echo   "dependencies": {>> package.json
echo     "react": "^18.2.0",>> package.json
echo     "react-dom": "^18.2.0",>> package.json
echo     "react-scripts": "5.0.1",>> package.json
echo     "lucide-react": "^0.263.1",>> package.json
echo     "express": "^4.18.2",>> package.json
echo     "sqlite3": "^5.1.6",>> package.json
echo     "cors": "^2.8.5",>> package.json
echo     "body-parser": "^1.20.2">> package.json
echo   },>> package.json
echo   "scripts": {>> package.json
echo     "start": "react-scripts start">> package.json
echo   }>> package.json
echo }>> package.json

:: 4. Generate server.js (Clean Backend)
echo Generating Backend...
echo const express = require('express');> server.js
echo const sqlite3 = require('sqlite3').verbose();>> server.js
echo const cors = require('cors');>> server.js
echo const bodyParser = require('body-parser');>> server.js
echo const path = require('path');>> server.js
echo const app = express();>> server.js
echo const PORT = 5000;>> server.js
echo app.use(cors());>> server.js
echo app.use(bodyParser.json());>> server.js
echo const dbPath = path.resolve(__dirname, 'ladypath.db');>> server.js
echo const db = new sqlite3.Database(dbPath);>> server.js
echo db.serialize(() =^> {>> server.js
echo   db.run("CREATE TABLE IF NOT EXISTS messages (id INTEGER PRIMARY KEY AUTOINCREMENT, userName TEXT, text TEXT, timestamp DATETIME DEFAULT CURRENT_TIMESTAMP)");>> server.js
echo   db.run("CREATE TABLE IF NOT EXISTS journals (id INTEGER PRIMARY KEY AUTOINCREMENT, text TEXT, timestamp DATETIME DEFAULT CURRENT_TIMESTAMP)");>> server.js
echo });>> server.js
echo app.get('/api/messages', (req, res) =^> {>> server.js
echo   db.all("SELECT * FROM messages ORDER BY timestamp ASC", [], (err, rows) =^> {>> server.js
echo     if (err) return res.status(500).json({ error: err.message });>> server.js
echo     res.json(rows);>> server.js
echo   });>> server.js
echo });>> server.js
echo app.post('/api/messages', (req, res) =^> {>> server.js
echo   const { userName, text } = req.body;>> server.js
echo   db.run("INSERT INTO messages (userName, text) VALUES (?, ?)", [userName, text], function(err) {>> server.js
echo     if (err) return res.status(500).json({ error: err.message });>> server.js
echo     res.json({ id: this.lastID });>> server.js
echo   });>> server.js
echo });>> server.js
echo app.post('/api/journals', (req, res) =^> {>> server.js
echo   const { text } = req.body;>> server.js
echo   db.run("INSERT INTO journals (text) VALUES (?)", [text], function(err) {>> server.js
echo     if (err) return res.status(500).json({ error: err.message });>> server.js
echo     res.json({ id: this.lastID });>> server.js
echo   });>> server.js
echo });>> server.js
echo app.listen(PORT, () =^> console.log('Backend running on 5000'));>> server.js

:: 5. Generate src/App.jsx (Full Clean Frontend)
echo Generating App.jsx...
echo import React, { useState, useEffect, useRef } from 'react';> src/App.jsx
echo import { Heart, Phone, MessageSquare, Navigation, ChevronRight, Bell, Search, CheckCircle2, Menu, MoreHorizontal, Hotel, UserCheck, Star, Car, Camera, Coffee, Sparkles, MapPin, X, Send, Check, Bot, Loader2, AlertCircle, WifiOff } from 'lucide-react';>> src/App.jsx
echo const API_URL = "http://localhost:5000/api";>> src/App.jsx
echo const COLORS = { mint: '#D1FAE5', mintDark: '#065F46', lavender: '#EDE9FE', lavenderDark: '#5B21B6', peach: '#FFEDD5', peachDark: '#9A3412', sky: '#E0F2FE', skyDark: '#075985', pink: '#FCE7F3', pinkDark: '#9D174D', bg: '#F8FAFC', white: '#FFFFFF' };>> src/App.jsx
echo const LadyBotChat = () =^> {>> src/App.jsx
echo   const [messages, setMessages] = useState([{ id: '1', role: 'assistant', content: "Hello sister! I'm LadyBot. ✨" }]);>> src/App.jsx
echo   const [input, setInput] = useState("");>> src/App.jsx
echo   const [typing, setTyping] = useState(false);>> src/App.jsx
echo   const apiKey = ""; >> src/App.jsx
echo   const handleSend = async () =^> {>> src/App.jsx
echo     if (!input.trim() ^|^| typing) return;>> src/App.jsx
echo     const msg = { id: Date.now().toString(), role: 'user', content: input };>> src/App.jsx
echo     setMessages(prev =^> [...prev, msg]); setInput(""); setTyping(true);>> src/App.jsx
echo     try {>> src/App.jsx
echo       const res = await fetch("https://api.groq.com/openai/v1/chat/completions", {>> src/App.jsx
echo         method: "POST", headers: { "Authorization": "Bearer " + apiKey, "Content-Type": "application/json" },>> src/App.jsx
echo         body: JSON.stringify({ model: "llama-3.3-70b-versatile", messages: [{ role: "system", content: "You are a female travel safety assistant." }, msg] })>> src/App.jsx
echo       });>> src/App.jsx
echo       const data = await res.json();>> src/App.jsx
echo       setMessages(prev =^> [...prev, { id: 'bot', role: 'assistant', content: data.choices[0].message.content }]);>> src/App.jsx
echo     } catch (e) { console.error(e); } finally { setTyping(false); }>> src/App.jsx
echo   };>> src/App.jsx
echo   return (^<div className="flex flex-col h-[70vh]"^>^<h2 className="text-xl font-bold mb-4"^>LadyBot AI^</h2^>^<div className="flex-1 overflow-y-auto space-y-2 mb-4"^>{messages.map(m =^> (^<div key={m.id} className={m.role === 'user' ? 'text-right' : 'text-left'}^>^<div className={"inline-block p-3 rounded-2xl " + (m.role === 'user' ? 'bg-purple-100' : 'bg-white shadow-sm border border-slate-100')}^>^<p className="text-sm"^>{m.content}^</p^>^</div^>^</div^>))} {typing ^&^& ^<div className="text-xs italic"^>Thinking...^</div^>} ^</div^>^<div className="flex gap-2"^>^<input value={input} onChange={e =^> setInput(e.target.value)} onKeyPress={e =^> e.key === 'Enter' ^&^& handleSend()} placeholder="Type here..." className="flex-1 p-3 rounded-xl border-none outline-none shadow-inner bg-slate-50 text-sm" /^>^<button onClick={handleSend} className="p-3 bg-purple-500 text-white rounded-xl"^>^<Send size={18}/^>^</button^>^</div^>^</div^>);>> src/App.jsx
echo };>> src/App.jsx
echo const App = () =^> {>> src/App.jsx
echo   const [tab, setTab] = useState('home');>> src/App.jsx
echo   const [live, setLive] = useState(false);>> src/App.jsx
echo   useEffect(() =^> { fetch(API_URL + "/messages").then(r =^> setLive(r.ok)).catch(() =^> setLive(false)); }, []);>> src/App.jsx
echo   return (^<div style={{ backgroundColor: COLORS.bg }} className="min-h-screen text-slate-800 pb-20 font-sans"^>^<header className="bg-white p-5 shadow-sm flex justify-between items-center"^>^<div className="flex items-center gap-2"^>^<Sparkles className="text-purple-500" /^>^<h1 className="text-lg font-bold"^>LadyPath SQL^</h1^>^</div^>^<div className={"px-3 py-1 rounded-full text-[10px] font-bold " + (live ? "bg-emerald-50 text-emerald-600" : "bg-rose-50 text-rose-600")}^>{live ? "SQL CONNECTED" : "OFFLINE"} ^</div^>^</header^>^<main className="p-6"^>{tab === 'home' ^&^& (^<div className="p-10 rounded-[2.5rem] bg-white shadow-sm text-center"^>^<h2 className="text-3xl font-bold mb-2"^>Safe Travels^</h2^>^<p className="text-slate-500 text-sm"^>Your private SQLite vault is ready.^</p^>^</div^>)} {tab === 'ai' ^&^& ^<LadyBotChat /^>} ^</main^>^<nav className="fixed bottom-0 left-0 right-0 bg-white border-t p-4 flex justify-around shadow-lg"^>^<button onClick={() =^> setTab('home')} className={tab==='home' ? 'text-purple-600' : 'text-slate-400'}^>^<Heart /^>^<span className="text-[10px] block font-bold"^>Home^</span^>^</button^>^<button onClick={() =^> setTab('ai')} className={tab==='ai' ? 'text-purple-600' : 'text-slate-400'}^>^<Bot /^>^<span className="text-[10px] block font-bold"^>LadyBot^</span^>^</button^>^</nav^>^</div^>);>> src/App.jsx
echo };>> src/App.jsx
echo export default App;>> src/App.jsx

:: 6. Generate src/index.js
echo import React from 'react'; > src/index.js
echo import ReactDOM from 'react-dom/client'; >> src/index.js
echo import App from './App'; >> src/index.js
echo const root = ReactDOM.createRoot(document.getElementById('root')); >> src/index.js
echo root.render(^<App /^>); >> src/index.js

:: 7. Generate public/index.html
echo ^<html^>^<head^>^<script src="https://cdn.tailwindcss.com"^>^</script^>^</head^>^<body^>^<div id="root"^>^</div^>^</body^>^</html^> > public/index.html

:: 8. Final Install and Launch
echo Installing dependencies (may take a few minutes)...
call npm install >nul
echo Launching services...
start /b node server.js
call npm start
pause