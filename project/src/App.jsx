import React, { useState, useEffect, useRef } from 'react';
import { Heart, Phone, MessageSquare, Navigation, ChevronRight, Bell, Search, CheckCircle2, Menu, MoreHorizontal, Hotel, UserCheck, Star, Car, Camera, Coffee, Sparkles, MapPin, X, Send, Check, Bot, Loader2, AlertCircle, WifiOff } from 'lucide-react';
const API_URL = "http://localhost:5000/api";
const COLORS = { mint: '#D1FAE5', mintDark: '#065F46', lavender: '#EDE9FE', lavenderDark: '#5B21B6', peach: '#FFEDD5', peachDark: '#9A3412', sky: '#E0F2FE', skyDark: '#075985', pink: '#FCE7F3', pinkDark: '#9D174D', bg: '#F8FAFC', white: '#FFFFFF' };
const LadyBotChat = () => {
  const [messages, setMessages] = useState([{ id: '1', role: 'assistant', content: "Hello sister I'm LadyBot. ✨" }]);
  const [input, setInput] = useState("");
  const [typing, setTyping] = useState(false);
  const apiKey = import.meta.env.VITE_GROQ_API_KEY || "";
  const handleSend = async () => {
    if (input.trim() || typing) return;
    const msg = { id: Date.now().toString(), role: 'user', content: input };
    setMessages(prev => [...prev, msg]); setInput(""); setTyping(true);
    try {
      const res = await fetch("https://api.groq.com/openai/v1/chat/completions", {
        method: "POST", headers: { "Authorization": "Bearer " + apiKey, "Content-Type": "application/json" },
        body: JSON.stringify({ model: "llama-3.3-70b-versatile", messages: [{ role: "system", content: "You are a female travel safety assistant." }, msg] })
      });
      const data = await res.json();
      setMessages(prev => [...prev, { id: 'bot', role: 'assistant', content: data.choices[0].message.content }]);
    } catch (e) { console.error(e); } finally { setTyping(false); }
  };
  return (<div className="flex flex-col h-[70vh]"><h2 className="text-xl font-bold mb-4">LadyBot AI</h2><div className="flex-1 overflow-y-auto space-y-2 mb-4">{messages.map(m => (<div key={m.id} className={m.role === 'user' ? 'text-right' : 'text-left'}><div className={"inline-block p-3 rounded-2xl " + (m.role === 'user' ? 'bg-purple-100' : 'bg-white shadow-sm border border-slate-100')}><p className="text-sm">{m.content}</p></div></div>))} {typing && <div className="text-xs italic">Thinking...</div>} </div><div className="flex gap-2"><input value={input} onChange={e => setInput(e.target.value)} onKeyPress={e => e.key === 'Enter' && handleSend()} placeholder="Type here..." className="flex-1 p-3 rounded-xl border-none outline-none shadow-inner bg-slate-50 text-sm" /><button onClick={handleSend} className="p-3 bg-purple-500 text-white rounded-xl"><Send size={18}/></button></div></div>);
};
const App = () => {
  const [tab, setTab] = useState('home');
  const [live, setLive] = useState(false);
  useEffect(() => { fetch(API_URL + "/messages").then(r => setLive(r.ok)).catch(() => setLive(false)); }, []);
  return (<div style={{ backgroundColor: COLORS.bg }} className="min-h-screen text-slate-800 pb-20 font-sans"><header className="bg-white p-5 shadow-sm flex justify-between items-center"><div className="flex items-center gap-2"><Sparkles className="text-purple-500" /><h1 className="text-lg font-bold">LadyPath SQL</h1></div><div className={"px-3 py-1 rounded-full text-[10px] font-bold " + (live ? "bg-emerald-50 text-emerald-600" : "bg-rose-50 text-rose-600")}>{live ? "SQL CONNECTED" : "OFFLINE"} </div></header><main className="p-6">{tab === 'home' && (<div className="p-10 rounded-[2.5rem] bg-white shadow-sm text-center"><h2 className="text-3xl font-bold mb-2">Safe Travels</h2><p className="text-slate-500 text-sm">Your private SQLite vault is ready.</p></div>)} {tab === 'ai' && <LadyBotChat />} </main><nav className="fixed bottom-0 left-0 right-0 bg-white border-t p-4 flex justify-around shadow-lg"><button onClick={() => setTab('home')} className={tab==='home' ? 'text-purple-600' : 'text-slate-400'}><Heart /><span className="text-[10px] block font-bold">Home</span></button><button onClick={() => setTab('ai')} className={tab==='ai' ? 'text-purple-600' : 'text-slate-400'}><Bot /><span className="text-[10px] block font-bold">LadyBot</span></button></nav></div>);
};
export default App;
