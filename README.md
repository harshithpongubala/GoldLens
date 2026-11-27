# GoldLens

> **Track the Market. Understand the Moment.**  
> *Institutional MCX Gold Commodity Derivatives & Arbitrage Intelligence Platform*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-goldlens--ten.vercel.app-gold?style=for-the-badge&logo=vercel&logoColor=white)](https://goldlens-ten.vercel.app/)
[![Frontend](https://img.shields.io/badge/Frontend-React%2018%20%7C%20TypeScript%20%7C%20Tailwind%20CSS-blue?style=for-the-badge)](https://goldlens-ten.vercel.app/)
[![Backend](https://img.shields.io/badge/Backend-FastAPI%20%7C%20Python%203.10+-009688?style=for-the-badge&logo=fastapi&logoColor=white)](https://github.com/harshithpongubala/GoldLens)
[![GitHub Repo](https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github)](https://github.com/harshithpongubala/GoldLens)
[![License](https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge)](LICENSE)

🔗 **Live Application Demo:** [https://goldlens-ten.vercel.app/](https://goldlens-ten.vercel.app/)

---

## 📌 Overview

**GoldLens** is an institutional-grade commodity derivatives analytics and quantitative intelligence web platform engineered for real-time tracking, relative-value basis analysis, and statistical mean-reversion arbitrage across Multi Commodity Exchange of India (MCX) gold futures contracts.

Built with a high-performance modern web stack featuring **React 18, TypeScript, and Tailwind CSS** on the frontend, paired with an asynchronous **FastAPI** analytical backend, GoldLens empowers quantitative traders, commodity analysts, and physical bullion dealers to monitor price dislocations between standard bullion benchmarks and fractional micro-lot contracts.

---

## 🎯 Domain & Market Problem

On the MCX exchange, gold futures trade across contracts with varying quotation units, lot sizes, and fineness grades:
- **GOLDM (Gold Mini):** Quoted per 10g, 100g lot, 995 fineness *(Institutional Benchmark Reference)*
- **GOLDTEN (Gold 10):** Quoted per 10g, 10g lot, 995 fineness
- **GOLDGUINEA (Gold Guinea):** Quoted per 8g, 8g lot (1 coin), 995 fineness
- **GOLDPETAL (Gold Petal):** Quoted per 1g, 1g lot, 999 fine bullion

Because quotation units and physical deliverables differ, direct raw price comparison creates an optical distortion. **GoldLens** resolves this by mathematically normalizing all contracts to a standard **₹/10g 995-grade equivalent basis**, tracking rolling basis spreads, and evaluating statistical dislocations via $Z$-score thresholds.

---

## 🚀 Key Features

1. **Modern Reactive Frontend Architecture**:
   - Built with **React 18**, **TypeScript**, and **Tailwind CSS**.
   - Obsidian dark glassmorphic UI accented with bullion gold (`#EAB308`), responsive layouts, and interactive Recharts data visualizations.
   - Component-driven state management with clean separation of concerns.

2. **Cross-Contract Normalization Calculator**:
   - Real-time conversion of any contract quotation into standardized 10g and 1g benchmarks.
   - Purity fineness adjustment toggle ($995/999$) with exact mathematical precision.

3. **Walk-Forward Mean-Reversion Backtesting Engine**:
   - Quantitative simulation engine modeling realistic exchange execution.
   - Strictly non-lookahead next-bar Open fills, exit reversion thresholds ($|Z| \le 0.5\sigma$), max holding stop-outs, and 4-leg transaction friction ($5.0$ bps).
   - Comprehensive scorecard (Total Trades, Win Rate %, Net Return %, Profit Factor, Max Drawdown %) alongside detailed trade logs.

4. **Multi-Source Bhavcopy Ingestion & Normalization**:
   - Ingestion of authentic MCX Bhavcopy archives with 14 fuzzy column aliases.
   - Automatic filtering of option contracts (`CE`, `PE`, `OPTFUT`) and data deduplication.

5. **Single-Trading-Day Snapshot Intelligence**:
   - Automatically detects sessions with insufficient historical depth ($N < 5$) for rolling 20-day SMA statistics.
   - Gracefully suppresses ungrounded Bollinger Band forecasts and surfaces static spread breakdowns with amber alert banners.

6. **Unified FastAPI Analytical Backend**:
   - High-throughput asynchronous Python REST API serving normalization, Z-score analytics, Bhavcopy ingestion, and backtest simulations.

---

## 📁 Repository Structure

```
GoldLens/
├── backend/
│   ├── analytics.py        # Statistical calculations, Z-scores & Bollinger Bands
│   ├── backtest.py         # Quantitative walk-forward backtest simulation engine
│   ├── ingestion.py        # MCX Bhavcopy parser, fuzzy column matcher & validation
│   ├── main.py             # FastAPI REST application & endpoint routes
│   ├── models.py           # Pydantic data schemas & contracts
│   ├── normalization.py    # Quotation unit conversion & purity normalization math
│   ├── requirements.txt    # Python dependencies
│   ├── test_api.py         # Pytest API integration test suite
│   └── test_ingestion.py   # Pytest Bhavcopy schema & parsing tests
├── data/
│   └── genuine/            # Official MCX historical Bhavcopy datasets
├── frontend/
│   ├── src/                # React 18 TypeScript source code
│   │   ├── components/     # UI components & Recharts analytics views
│   │   ├── types/          # TypeScript domain type definitions
│   │   ├── App.tsx         # Main application container
│   │   └── main.tsx        # React entrypoint
│   ├── package.json        # Frontend dependencies & scripts
│   ├── tailwind.config.js  # Obsidian & gold styling theme
│   └── vite.config.ts      # Vite configuration
├── Launch_GoldLens.bat     # Windows production launcher
├── Launch_GoldLens_Dev.bat # Windows development launcher (Vite + FastAPI)
└── README.md               # Project documentation
```

---

## 🛠️ Getting Started

### Prerequisites
- Python 3.10+ (with `pip`)
- Node.js 18+ & npm (for frontend development)
- Any modern web browser (Chrome, Edge, Firefox, Safari)

---

### 🌐 Live Online Demo (No Installation Required)

Experience the live application hosted directly on Vercel:  
👉 **[https://goldlens-ten.vercel.app/](https://goldlens-ten.vercel.app/)**

---

### Method 1: Local Full-Stack Development Mode

1. **Clone the repository:**
   ```bash
   git clone https://github.com/harshithpongubala/GoldLens.git
   cd GoldLens
   ```

2. **Start the FastAPI Backend:**
   ```bash
   cd backend
   pip install -r requirements.txt
   uvicorn main:app --host 127.0.0.1 --port 8000 --reload
   ```

3. **Start the Frontend (in a separate terminal):**
   ```bash
   cd frontend
   npm install
   npm run dev
   ```

4. Open your browser at:
   👉 **`http://localhost:5173/`**

---

### Method 2: Running Automated Backend Unit Tests

Execute the comprehensive Pytest verification suite:

```bash
cd backend
pytest test_api.py test_ingestion.py -v
```

All test suites validate API contracts, Bhavcopy schema mapping, and quantitative normalization precision.

---

## ⚖️ License

Distributed under the MIT License. Open source and available for academic, institutional, and research use.
