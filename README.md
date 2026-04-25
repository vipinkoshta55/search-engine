# 🔍 Perplexity Clone

A lightweight AI search assistant built with Flutter, Python Flask, Google's Gemini, and Sentence Transformers.

## 🚀 Tech Stack

- **🎯 Frontend**: Flutter
- **⚙️ Backend**: Python Flask (located in `server/` directory inside Flutter project)
- **🧠 AI Model**: Google Gemini
- **🔢 Vector Embeddings**: Sentence Transformers
- **🕸️ Web Scraping**: Trafilatura

## ✨ Features

- 🤖 AI-powered search with real-time answers
- 🌐 Web content scraping and processing
- 🔎 Semantic search with vector embeddings
- 📚 Source citations for all responses
- 💬 Conversation history

## ⚡ Quick Setup

### 📋 Prerequisites

- 🐍 Python 3.9+
- 📱 Flutter SDK
- 🔑 Gemini API key

### 🔧 Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/perplexity-clone.git
cd perplexity-clone
```

2. Set up backend (located inside Flutter project):
```bash
cd server
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
```

3. Configure environment:
```bash
# Add your Gemini API key to server/.env
```

4. Set up Flutter frontend:
```bash
flutter pub get
```

5. Run the app:
```bash
# Start Flask server
cd server
flask run

# In another terminal, run Flutter app
flutter run
```

## 📂 Project Structure

```
perplexity-clone/
├── lib/                 # Flutter app
├── server/              # Flask backend
│   ├── app.py           # Main Flask application
│   ├── search.py        # Web scraping & search logic
│   ├── embeddings.py    # Sentence Transformers implementation
│   └── gemini_api.py    # Gemini integration
└── README.md
```

## 🔄 How It Works

1. 💻 User submits a question through the Flutter UI
2. 🕸️ Flask backend scrapes relevant web content
3. 🧮 Sentence Transformers creates vector embeddings for semantic search
4. 🧠 Gemini AI generates comprehensive answers with citations
5. 📱 Results are displayed in the Flutter UI

## 📜 License

MIT
