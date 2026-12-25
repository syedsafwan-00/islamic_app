# API Compliance & Content Integrity Notes

This document tracks every data source used by the app, its official terms, caching rules, and secret-handling policy.

## Core Content Rules (All Phases)
1. Never use AI to generate, edit, translate, grade, or fill in Quran, Hadith, tafsir, biographies, dates, duas, or cross-section links.
2. Every item displays its exact source (`SourceAttribution`).
3. Missing fields display `"Not available"`.
4. No scraping of websites.
5. API secrets live ONLY on the backend server, never in the Flutter app.

## Planned Sources
| Section | Official Source | Auth Type | Offline Cache Flag | Notes |
| :--- | :--- | :--- | :--- | :--- |
| Quran | Quran Foundation API (`https://apis.quran.foundation/`) | OAuth2 Client Credentials (backend only) | Review Developer Terms before enabling in Phase 2 | Do not use deprecated `api.quran.com` endpoints. |
| Hadith (6 books) | Official Sunnah.com API | `X-API-Key` (backend only) | Review Sunnah.com terms before enabling in Phase 3 | Scraping and mass reproduction prohibited. Compare fetched vs source counts. |
| Scholars | Wikidata & Wikipedia APIs + Admin-verified entries | Public API with User-Agent (via backend) | Allowed with attribution (CC BY-SA) | Keep revision URLs and license attribution. |
| History | Admin-verified Firestore dataset | Read-only public / Admin write | Allowed for verified entries | Start with 20 major events verified by the project owner. |
| Prayer Times | On-device `adhan` library | None (local math) | N/A | No network call needed. |
| Masjid Times | Firebase Firestore | Read-only public / Approved Masjid Admin write | Allowed (offline copy with `lastUpdated`) | Real-time updates restricted by Firestore Security Rules. |
