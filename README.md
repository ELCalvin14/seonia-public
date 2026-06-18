SEONIA

AI-powered inclusive learning assistant for primary education.
SEONIA generates personalized, curriculum-aligned activities, tracks student progress and provides teachers with meaningful reports — optimized for accessibility and learners with special needs.

Quick badges (copy / replace)

![Flutter](https://img.shields.io/badge/Flutter-3.0-blue.svg) ![License](https://img.shields.io/badge/license-MIT-green.svg) ![Build](https://img.shields.io/badge/build-pending-yellow.svg)

Features

Personalized activity generation per formative field (Lenguajes, Ciencia, Ética, Comunidad).

Lightweight Flutter app (mobile & tablet) with child-friendly UI.

AI content generation / adaptation using Vertex AI / Gemini (server-side).

Offline-first behaviour with graceful degradation and connectivity overlay.

Progress tracking, teacher dashboard and printable reports.

Accessibility and UX designed for early primary students and neurodiverse learners.

Small, auditable backend pipelines (Cloud Functions / Firestore) and secure auth.

Why SEONIA?

SEONIA helps teachers scale differentiated instruction by combining simple teacher inputs with AI-generated activities that the teacher can review. Focuses on ethical data handling, teacher-in-the-loop validation and accessible interfaces for young learners.

Tech stack

Frontend: Flutter (Dart) — mobile UI and interactions

Backend: Google Cloud Functions / Firestore (recommendation), optional Supabase for auth/storage

AI: Vertex AI (Gemini) for content generation and adaptation; alternative local/lightweight models for offline inference

Analytics / Monitoring: Cloud Logging & Cloud Monitoring

CI/CD: GitHub Actions (build, test, deploy)

Storage: Firestore / Cloud Storage (artifacts, images)

Architecture (high level)

Flutter app (student and teacher flows) → calls API endpoints for reports, activity generation.

Cloud Functions (or Cloud Run) → receives prompts, orchestrates calls to Vertex AI, stores generated JSON activities in Firestore.

Firestore stores users, student progress, activities, and history.

Teacher dashboard (in-app) reads aggregated metrics and exports reports (PDF).

Auth: Firebase Auth or Supabase Auth with role separation (teacher / student).

Getting started (developer)

Minimal steps to run locally for development.

Prerequisites

Flutter (matching project SDK, e.g. Flutter 3.x + Dart 3.9.x — check pubspec.yaml)

Android Studio / Xcode for device/emulator

Google Cloud project with Vertex AI enabled (for AI features) — optional for local dev

Firebase project or Supabase account for auth and Firestore

Setup

Clone repository

git clone https://github.com/<your-org>/seonia.git
cd seonia


Install packages

flutter pub get


Create .env or lib/config.dart (example) with keys:

FIREBASE_API_KEY=...
FIREBASE_PROJECT_ID=...
VERTEX_AI_KEY=...
BACKEND_URL=https://your-cloud-function-url


Run on emulator / device:

flutter run

Developer notes

Keep AI prompts and logic on server side — never embed sensitive API keys in the mobile client.

Use teacher-in-the-loop: every auto-generated activity should be reviewable and editable by a teacher before publishing to students.

Provide clear, simple fallback content for offline mode and show a blocking overlay until connectivity is reestablished (improves predictability for kids).

Use feature flags for progressive rollout of new AI features.

Testing & CI

Use GitHub Actions to run flutter analyze, flutter test and build artifacts.

Consider a separate pipeline for release builds (Android aab, iOS ipa) using secure secrets (keystore, Apple credentials).

Contributing

Fork the repo

Create a feature branch feat/xxx

Open a PR with a clear description and reference to related issue

Follow code style, add tests for non-trivial logic, and keep UI changes in modular widgets

Project governance & recommended branches

main — production (protected)

develop — integration branch

feature/* — feature branches

Use protected branches + PR reviews + CI passing before merge

Privacy & ethics

Collect minimal PII (name, grade, pseudonymous IDs).

Use TLS for all network requests.

Provide data export and deletion endpoints (GDPR/Local compliance).

Keep sensitive model prompts and logs anonymized.

Roadmap (suggested)

v1.0 — Core app: student activities + teacher dashboard

v1.1 — AI-driven adaptation + review workflow

v1.2 — Offline model or local small model fallback

v2.0 — Multi-language support, advanced analytics, export templates (PDF/Excel)

License

MIT — see LICENSE for details.

Contacts

Maintainer: Luis Jerónimo Loera

Email: jeronimoloera@example.com

LinkedIn: https://www.linkedin.com/in/jeronimoloera
