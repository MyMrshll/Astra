# Astra AI Study Companion
## Product Requirements Document (PRD)

> **Version:** 1.0  
> **Status:** Active Development  
> **Platform:** Flutter (Android & iOS)  
> **Design Source:** Stitch Project `6818229466051546047`  
> **Last Updated:** 2026-05-29

---

## 1. Product Positioning

### Product Category
- AI-powered Education Companion
- Productivity + Learning Hybrid App
- Emotional Learning Assistant

### Market Position

> *"AI Study Companion yang terasa seperti partner belajar personal, bukan aplikasi belajar biasa."*

| Kompetitor | Fokus | Astra Berbeda Karena |
|---|---|---|
| Duolingo | Gamifikasi agresif | Calming, tidak memaksa |
| Notion | Productivity-heavy | Emotional comfort first |
| Quizlet | Flashcard-centric | AI companionship |
| Khan Academy | Content-centric | Adaptive experience |

**Astra fokus pada:** emotional comfort · AI companionship · deep focus learning · adaptive study experience

---

## 2. User Persona

### Persona 1 — "Night Learner"
| Aspek | Detail |
|---|---|
| **Profile** | Mahasiswa semester 2–6, belajar dominan malam hari |
| **Pain Points** | Sulit fokus lama, belajar terasa sendirian, cepat burnout |
| **Goals** | Ada "teman belajar", konsisten, fokus tanpa distraksi |
| **Fitur Favorit** | Focus Room · Companion Chat · Encouragement AI |

### Persona 2 — "Structured Achiever"
| Aspek | Detail |
|---|---|
| **Profile** | Pelajar SMA ambisius, suka tracking progress, target nilai tinggi |
| **Pain Points** | Materi terlalu banyak, tidak tahu prioritas belajar |
| **Goals** | Study planning otomatis, progress analytics, quiz & repetition |
| **Fitur Favorit** | XP system · AI quiz generator · Weekly report |

### Persona 3 — "Anxious Learner"
| Aspek | Detail |
|---|---|
| **Profile** | Mudah stres saat belajar, overwhelmed dengan app produktivitas |
| **Pain Points** | UI terlalu ramai, takut tertinggal, sulit mulai belajar |
| **Goals** | Lingkungan belajar tenang, motivasi lembut, tidak merasa dihakimi |
| **Fitur Favorit** | Calming UI · Soft encouragement · Companion personality |

---

## 3. Product Goals & KPI

### Primary Goals

| Goal | KPI |
|---|---|
| Meningkatkan konsistensi belajar | Daily Active Users |
| Menambah durasi fokus | Avg Focus Session |
| Membangun emotional attachment | Retention Day-7 |
| Meningkatkan engagement AI | Avg Messages/User |

### KPI Target — MVP 3 Bulan

| Metric | Target |
|---|---|
| D1 Retention | 45% |
| D7 Retention | 25% |
| Avg Session Duration | 18 menit |
| Avg Focus Sessions/week | 8 |
| Chat Engagement | 20 msg/user/week |
| Crash Free Rate | 99.2% |

---

## 4. Information Architecture

```
Astra App
├── Onboarding
│   ├── Welcome
│   ├── AI Introduction
│   └── Companion Selection
├── Home Dashboard
│   ├── Daily Progress
│   ├── Quick Actions
│   ├── Recommended Study
│   └── Streak Overview
├── AI Companion
│   ├── Chat
│   ├── Live Mentor
│   ├── Study Help
│   └── Emotional Support
├── Study Library
│   ├── Subjects
│   ├── Materials
│   ├── Saved Notes
│   └── Flashcards
├── Focus Room
│   ├── Pomodoro
│   ├── Deep Work
│   ├── Analytics
│   └── Ambient Audio
└── Profile
    ├── Progress
    ├── Achievements
    ├── Settings
    └── AI Preferences
```

---

## 5. AI System Architecture

### AI Layer

```
Flutter App
    │
    ▼
API Gateway (Cloud Functions)
    │
    ├── Gemini API
    ├── OpenAI API (fallback)
    └── Local Prompt Engine
            │
            ▼
    Personality System
    ├── Luna Persona
    ├── Nova Persona
    └── Sage Persona
```

### Companion Personality Matrix

| Companion | Personality | Tone | Emoji Usage |
|---|---|---|---|
| Luna | Calm & Caring | Lembut, menenangkan | Minimal |
| Nova | Energetic | Cheerful, antusias | Medium |
| Sage | Analytical | Formal-friendly | Rare |

### AI Context Memory

```json
{
  "user_name": "Aldi",
  "favorite_subject": "Matematika",
  "study_goal": "UTBK",
  "focus_pattern": "night",
  "current_streak": 6,
  "mood_pattern": "anxious_before_exam",
  "recent_topics": ["integral", "limit", "turunan"]
}
```

---

## 6. Feature Requirements

### 6.1 AI Companion Chat

| ID | Requirement | Priority |
|---|---|---|
| CHAT-01 | User dapat mengirim pesan teks | P0 |
| CHAT-02 | AI merespon realtime (streaming) | P0 |
| CHAT-03 | AI mempertahankan personality companion | P0 |
| CHAT-04 | AI menyimpan memory percakapan | P1 |
| CHAT-05 | Suggested prompts otomatis | P1 |

**Future:** voice input/output · OCR scanner · equation solver

### 6.2 Focus Room

| Mode | Duration | ID | Requirement | Priority |
|---|---|---|---|---|
| Pomodoro | 25m | FOCUS-01 | Timer start/pause/reset | P0 |
| Deep Work | 45m | FOCUS-02 | Session tersimpan | P1 |
| Short Burst | 15m | FOCUS-03 | AI encouragement | P1 |
| — | — | FOCUS-04 | Ambient sound | P2 |
| — | — | FOCUS-05 | Session analytics | P2 |

### 6.3 Study Library

Content types: PDF · Flashcard · Video · Summary Notes · AI Quiz

```json
{
  "title": "Limit Function Basics",
  "subject": "Mathematics",
  "difficulty": "Intermediate",
  "duration_minutes": 15,
  "type": "Summary",
  "tags": ["limit", "kalkulus", "UTBK"]
}
```

---

## 7. Backend Architecture

```
Firebase
├── Authentication     → Google Sign-In, Email/Password
├── Firestore          → User data, sessions, chat history
├── Cloud Functions    → AI proxy, notification triggers
├── Storage            → Study materials, user assets
└── FCM                → Push notifications
```

### Firestore Schema

**`users/{uid}`**
```json
{
  "name": "string",
  "email": "string",
  "selected_companion": "Luna",
  "study_goal": "UTBK",
  "xp": 0,
  "level": 1,
  "current_streak": 0,
  "created_at": "timestamp"
}
```

**`focus_sessions/{id}`**
```json
{
  "uid": "string",
  "mode": "Pomodoro",
  "duration_minutes": 25,
  "completed": true,
  "subject": "Matematika",
  "created_at": "timestamp"
}
```

**`chat_history/{uid}`**
```json
{
  "companion": "Luna",
  "messages": [
    { "role": "user", "content": "...", "ts": "timestamp" },
    { "role": "assistant", "content": "...", "ts": "timestamp" }
  ]
}
```

---

## 8. Security & Privacy

- Encrypted local cache (Flutter secure storage)
- Firebase security rules (per-user data isolation)
- API proxy via Cloud Functions — no key exposure di client
- AI safety: toxic content filter, self-harm detection, hallucination mitigation

---

## 9. Monetization

### Tier Comparison

| Fitur | Free | Astra+ |
|---|---|---|
| AI Chat | 20 msg/hari | Unlimited |
| AI Memory | ❌ | ✅ |
| AI Quiz Generator | ❌ | ✅ |
| Live Mentor | ❌ | ✅ |
| Focus Modes | Pomodoro only | Semua mode |
| Ambient Audio | ❌ | ✅ |
| Cloud Sync | ❌ | ✅ |

### Pricing

| Plan | Harga |
|---|---|
| Monthly | Rp 39.000 / bulan |
| Yearly | Rp 299.000 / tahun (~Rp 24.900/bulan) |

---

## 10. Gamification

### XP Formula

```
XP = (FocusMinutes × 2) + (QuizScore × 5) + (StudyStreak × 10)
```

### Level Progression

| Level | Nama | XP |
|---|---|---|
| 1 | Pelajar Baru | 0 |
| 2 | Penjelajah | 100 |
| 3 | Fokus Sejati | 250 |
| 4 | Scholar | 500 |
| 5 | Astra Master | 900 |

### Achievements

| Badge | Trigger |
|---|---|
| 🌙 Night Owl | 10x belajar di atas jam 10 malam |
| 🔥 7-Day Streak | 7 hari berturut-turut |
| ⚡ Speed Learner | 3 sesi fokus dalam 1 hari |
| 🎯 Perfect Quiz | Skor 100% di kuis |

---

## 11. Notifications

| Type | Contoh | Timing |
|---|---|---|
| Study Reminder | "Waktunya fokus 25 menit 🌙" | Custom |
| Streak Motivation | "Kamu sudah belajar 4 hari berturut-turut!" | Daily |
| Re-engagement | "Nova menunggumu kembali belajar 🚀" | D3 inactive |
| Achievement | "Badge baru: Night Owl 🌙 diraih!" | On trigger |
| Weekly Report | "Minggu ini kamu belajar 3 jam lebih banyak!" | Senin pagi |

---

## 12. Accessibility

| Area | Requirement |
|---|---|
| Typography | Dynamic text scaling |
| Navigation | Screen reader (Semantics) |
| Contrast | WCAG AA minimum (4.5:1) |
| Motion | Respect system reduce-motion |
| Touch Targets | Minimum 48×48dp |

---

## 13. Performance Targets

| Metric | Target |
|---|---|
| Cold Start | < 2.5 detik |
| Screen Transition | < 300ms |
| Chat Response | < 2 detik (streaming) |
| Memory Usage | < 250MB |
| APK Size | < 50MB |
| Frame Rate | 60fps minimum |

---

## 14. Analytics Events

```
app_opened · onboarding_completed
companion_selected { companion }
focus_started { mode, duration } · focus_completed
chat_message_sent { companion, word_count }
material_viewed { type, subject } · material_bookmarked
streak_claimed { day } · level_up { new_level }
achievement_unlocked { badge }
premium_cta_shown · premium_purchase_completed
```

---

## 15. Development Roadmap

### Phase 1 — MVP Core (Minggu 1–3)
- [x] Flutter project + design system (Ethereal Intellect)
- [x] Onboarding, Companion Selection
- [x] Home Dashboard, Chat, Library, Focus Room
- [ ] Gemini API integration (real AI responses)
- [ ] Firebase Auth (Google Sign-In)
- [ ] Firestore (user data + focus sessions)
- [ ] Analytics events setup

### Phase 2 — Emotional Engagement (Minggu 4–6)
- [ ] AI context memory (personality-aware)
- [ ] Streak system + daily notifications
- [ ] XP & Level system
- [ ] Focus session history & grafik mingguan

### Phase 3 — Intelligent Learning (Minggu 7–10)
- [ ] AI quiz generator dari topik pilihan
- [ ] Flashcard + spaced repetition algorithm
- [ ] Live Mentor screen (dari Stitch design)
- [ ] Voice mode (TTS companion response)

### Phase 4 — Ecosystem Expansion (Bulan 3+)
- [ ] Web dashboard
- [ ] Collaborative study room
- [ ] Camera homework solver (OCR + AI)
- [ ] AI avatar animation (Lottie)
- [ ] Wearable integration

---

## 16. Folder Expansion Plan

```
lib/features/
├── analytics/       → Usage tracking, session charts
├── profile/         → User profile, achievements
├── notifications/   → Local + FCM handler
├── flashcards/      → Flashcard + spaced repetition
├── quizzes/         → AI quiz generator + session
├── mentor/          → Live Mentor screen
├── gamification/    → XP, levels, badges, streak
└── settings/        → App & AI preferences
```

---

## 17. Astra 2.0 — Future Vision

| Feature | Description |
|---|---|
| AI Study Roadmap | Generate jadwal belajar 3 bulan otomatis |
| Real-time Tutoring | Session interaktif dengan AI |
| Camera Homework Solver | Foto soal → AI solve + explain |
| AI Voice Companion | Suara natural untuk companion |
| Multiplayer Study Room | Belajar bareng teman real-time |
| Wearable Focus Tracking | Smartwatch integration |

---

## 18. Product Philosophy

> *"Astra bukan hanya aplikasi belajar. Astra dirancang menjadi ruang belajar digital yang terasa aman, tenang, dan personal."*

Astra membantu user:
- ✅ Tetap **konsisten** tanpa tekanan
- ✅ Tidak merasa **sendirian** saat belajar
- ✅ **Menikmati** proses belajar
- ✅ Membangun hubungan **emosional positif** dengan belajar

---

*Astra AI Study Companion — PRD v1.0 · 2026-05-29*
