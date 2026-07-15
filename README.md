<p align="center">
  <img src="https://img.shields.io/badge/Platform-React%20Native-61DAFB?style=for-the-badge&logo=react&logoColor=white"/>
  <img src="https://img.shields.io/badge/Backend-Python%20Flask-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
  <img src="https://img.shields.io/badge/Database-PostgreSQL-336791?style=for-the-badge&logo=postgresql&logoColor=white"/>
  <img src="https://img.shields.io/badge/NLP-spaCy%20%7C%20HuggingFace-FF6F00?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Status-Phase%201%20In%20Progress-0E7C7B?style=for-the-badge"/>
</p>

<h1 align="center">💧 HeavyGuard</h1>
<h3 align="center">NLP-Driven Mobile Decision Support System for Heavy Metal Pollution Index Assessment</h3>

<p align="center">
  A mobile application that automates the computation of Heavy Metal Pollution Indices (HPI, HEI, PLI and more) from laboratory reports — bridging the gap between raw lab data and actionable environmental decisions.
</p>

---

## 📌 Table of Contents
- [About the Project](#about-the-project)
- [Key Features](#key-features)
- [System Architecture](#system-architecture)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Environment Variables](#environment-variables)
- [API Endpoints](#api-endpoints)
- [Team](#team)
- [Roadmap](#roadmap)
- [License](#license)

---

## 📖 About the Project

Heavy metal contamination in water and soil is a critical public health concern, particularly in industrial and agricultural regions of India. Despite well-established pollution indices such as **HPI**, **HEI**, **PLI**, **Hazard Index (HI)**, and the **Nemerow Index**, no standardized mobile tool exists to compute them in the field.

Field officers, researchers, and NGO workers currently rely on manual Excel spreadsheets — a process that is:
- ❌ Error-prone and time-consuming
- ❌ Inaccessible without a laptop
- ❌ Limited to a single regulatory standard (WHO or BIS)
- ❌ Incapable of auto-reading lab reports

**HeavyGuard** solves this by providing a mobile-first platform where users upload or enter lab report values and instantly receive:
- Computed indices with risk classification
- Multi-standard compliance check (WHO, BIS, USEPA, EU, ICMR)
- GPS-tagged sample on an interactive map
- Auto-generated narrative PDF report in English, Tamil, and Hindi

> This project is developed as a Final Year Project and is based on a Smart India Hackathon (SIH 2025) problem statement in the domain of **Environmental Informatics**.

---

## ✨ Key Features

### 🧠 Intelligent Lab Report Parser
- Upload any lab report PDF — scanned or digital
- OCR + Named Entity Recognition (NER) extracts metal names, values, and units automatically
- Auto unit normalization (ppm → mg/L → µg/L)
- Flags missing or ambiguous metal entries for user confirmation

### 🧮 Pollution Index Computation Engine
Computes all standard indices instantly from entered or extracted values:

| Index | Full Name |
|---|---|
| HPI | Heavy Metal Pollution Index |
| HEI | Heavy Metal Evaluation Index |
| PLI | Pollution Load Index |
| Cd | Degree of Contamination |
| HI | Hazard Index |
| NeI | Nemerow Pollution Index |

### 🚦 Risk Classification
- **Safe** → **Moderate** → **Severe** → **Critical**
- Based on WHO and BIS permissible limits

### 📊 Multi-Standard Compliance Engine
Simultaneously checks samples against:
- 🌍 WHO (World Health Organization)
- 🇮🇳 BIS (Bureau of Indian Standards)
- 🇺🇸 USEPA (US Environmental Protection Agency)
- 🇪🇺 EU Drinking Water Directive
- 🏥 ICMR (Indian Council of Medical Research)

### 📐 Index Sensitivity Analysis
- Real-time what-if simulator with interactive sliders
- Shows which metal to reduce and by how much to improve the risk category
- Identifies the single most impactful metal for remediation

### 📄 Automated Regulatory Report Generator (NLG)
- Auto-generates narrative PDF report from computed results
- Available in English, Tamil, and Hindi
- Structured to match CPCB submission format
- No manual writing needed

### 🗺️ Map Visualization
- GPS-tagged samples displayed as color-coded pins
- Green = Safe, Yellow = Moderate, Orange = Severe, Red = Critical

### 🔐 Security & Trust
- Role-based authentication (Farmer / Field Officer / Researcher)
- NABL lab accreditation verification
- Immutable audit trail for all submissions

---

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    React Native App                      │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐  │
│  │PDF Upload│ │Manual    │ │Map View  │ │Report    │  │
│  │+ OCR     │ │Entry Form│ │+ GPS Tag │ │Generator │  │
│  └────┬─────┘ └────┬─────┘ └────┬─────┘ └────┬─────┘  │
└───────┼────────────┼────────────┼─────────────┼────────┘
        │            │            │             │
        ▼            ▼            ▼             ▼
┌─────────────────────────────────────────────────────────┐
│                  Python Flask Backend                    │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐  │
│  │NLP/NER   │ │Index     │ │Compliance│ │NLG Report│  │
│  │Pipeline  │ │Engine    │ │Engine    │ │Generator │  │
│  └────┬─────┘ └────┬─────┘ └────┬─────┘ └────┬─────┘  │
└───────┼────────────┼────────────┼─────────────┼────────┘
        │            │            │             │
        ▼            ▼            ▼             ▼
┌─────────────────────────────────────────────────────────┐
│              PostgreSQL + PostGIS Database               │
│         Users │ Samples │ Metals │ Reports │ Logs        │
└─────────────────────────────────────────────────────────┘
```

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Mobile Frontend | React Native (Expo) |
| Backend API | Python Flask |
| Database | PostgreSQL + PostGIS |
| OCR | Tesseract OCR + pdfplumber |
| NLP / NER | spaCy, Hugging Face Transformers |
| Maps | Leaflet.js / React Native Maps |
| Charts | Chart.js / Plotly |
| Report Generation | ReportLab (PDF) |
| Authentication | JWT + bcrypt |
| Version Control | Git + GitHub |

---

## 📁 Project Structure

```
HeavyGuard/
│
├── mobile/                         # React Native frontend
│   ├── src/
│   │   ├── screens/                # App screens
│   │   │   ├── LoginScreen.js
│   │   │   ├── DashboardScreen.js
│   │   │   ├── DataEntryScreen.js
│   │   │   ├── ResultScreen.js
│   │   │   ├── MapScreen.js
│   │   │   └── ReportScreen.js
│   │   ├── components/             # Reusable UI components
│   │   ├── services/               # API calls
│   │   ├── utils/                  # Helpers
│   │   └── navigation/             # App navigation
│   ├── assets/
│   ├── app.json
│   └── package.json
│
├── backend/                        # Python Flask backend
│   ├── app/
│   │   ├── __init__.py
│   │   ├── routes/
│   │   │   ├── auth.py             # Login / register routes
│   │   │   ├── samples.py          # Sample submission routes
│   │   │   ├── indices.py          # Index computation routes
│   │   │   ├── reports.py          # Report generation routes
│   │   │   └── map.py              # Geospatial routes
│   │   ├── models/
│   │   │   ├── user.py
│   │   │   ├── sample.py
│   │   │   └── report.py
│   │   ├── services/
│   │   │   ├── nlp_parser.py       # OCR + NER pipeline
│   │   │   ├── index_engine.py     # HPI, HEI, PLI calculations
│   │   │   ├── compliance.py       # Multi-standard checker
│   │   │   ├── sensitivity.py      # What-if analysis
│   │   │   └── nlg_report.py       # NLG report generator
│   │   └── utils/
│   │       ├── unit_converter.py   # ppm/ppb/mg/L conversion
│   │       └── nabl_verifier.py    # Lab accreditation check
│   ├── tests/
│   ├── requirements.txt
│   └── run.py
│
├── database/
│   ├── schema.sql                  # DB schema
│   └── seeds/                      # Sample test data
│
├── nlp/
│   ├── training_data/              # NER training data
│   ├── models/                     # Trained spaCy models
│   └── train_ner.py                # NER training script
│
├── docs/
│   ├── architecture.md
│   ├── api_reference.md
│   └── research_paper_draft.md
│
├── .env.example
├── .gitignore
├── docker-compose.yml
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites
Make sure you have these installed:
- Node.js v18+
- Python 3.10+
- PostgreSQL 14+
- Expo CLI (`npm install -g expo-cli`)
- Git

---

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/HeavyGuard.git
cd HeavyGuard
```

---

### 2. Backend Setup

```bash
cd backend
python -m venv venv

# On Windows:
venv\Scripts\activate

# On Mac/Linux:
source venv/bin/activate

pip install -r requirements.txt
```

Create your `.env` file (see [Environment Variables](#environment-variables)):
```bash
cp ../.env.example .env
```

Set up the database:
```bash
psql -U postgres -c "CREATE DATABASE heavyguard;"
psql -U postgres -d heavyguard -f ../database/schema.sql
```

Run the backend:
```bash
python run.py
```
Backend runs on `http://localhost:5000`

---

### 3. Mobile App Setup

```bash
cd ../mobile
npm install
npx expo start
```

Scan the QR code with the **Expo Go** app on your phone, or press:
- `a` for Android emulator
- `i` for iOS simulator
- `w` for web browser

---

### 4. NLP Model Setup

```bash
cd ../nlp
pip install spacy
python -m spacy download en_core_web_sm
python train_ner.py
```

---

## 🔑 Environment Variables

Create a `.env` file in the `backend/` folder based on `.env.example`:

```env
# Database
DATABASE_URL=postgresql://postgres:password@localhost:5432/heavyguard

# JWT Auth
JWT_SECRET_KEY=your_secret_key_here
JWT_EXPIRY_HOURS=24

# OCR
TESSERACT_PATH=/usr/bin/tesseract

# App
FLASK_ENV=development
FLASK_DEBUG=True
PORT=5000
```

---

## 📡 API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| POST | `/api/auth/register` | Register new user |
| POST | `/api/auth/login` | Login and get token |
| POST | `/api/samples/manual` | Submit manual metal values |
| POST | `/api/samples/upload` | Upload PDF lab report |
| GET | `/api/samples/:id/indices` | Get computed indices |
| GET | `/api/samples/:id/compliance` | Get multi-standard matrix |
| GET | `/api/samples/:id/sensitivity` | Get sensitivity analysis |
| POST | `/api/reports/generate` | Generate NLG PDF report |
| GET | `/api/map/samples` | Get all GPS-tagged samples |

Full API documentation: [`docs/api_reference.md`](docs/api_reference.md)

---

## 👥 Team

| Name | Role | GitHub |
|---|---|---|
| Member 1 | Mobile App + OCR + UI | @member1 |
| Member 2 | Backend + Index Engine + NLP | @member2 |
| Member 3 | NLG Reports + Compliance + Database | @member3 |

> Department of Computer Science & Engineering
> Final Year Project — 2024–2025

---

## 🗺️ Roadmap

### ✅ Phase 1 (Current Semester)
- [x] Repository setup and project structure
- [ ] Role-based authentication system
- [ ] Manual metal concentration entry form
- [ ] OCR engine integration (Tesseract + pdfplumber)
- [ ] NER model training for metal entity extraction
- [ ] HPI, HEI, PLI, Cd, HI, Nemerow index computation
- [ ] Multi-standard compliance engine (WHO, BIS, USEPA, EU, ICMR)
- [ ] Index sensitivity analysis module
- [ ] GPS tagging and map visualization
- [ ] NLG report generator (English, Tamil, Hindi)
- [ ] NABL lab verification
- [ ] Audit trail implementation
- [ ] Phase 1 research paper submission

### 🔜 Phase 2 (Next Semester)
- [ ] ML-based pollution trend prediction (LSTM/XGBoost)
- [ ] Explainable AI with SHAP values
- [ ] Anomaly detection for fake submissions
- [ ] Federated Learning integration
- [ ] Blockchain-based immutable audit trail
- [ ] Admin review dashboard (web portal)
- [ ] Regional heatmap visualization
- [ ] Push notification alerts for threshold breaches
- [ ] Phase 2 research paper submission

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

<p align="center">
  Made with 💧 for cleaner water and safer communities
</p>
