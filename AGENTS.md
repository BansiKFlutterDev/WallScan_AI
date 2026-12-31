# AGENTS.md — Instructions for AI Coding Agents

This file provides a concise operational summary for AI coding agents working on **WallScan AI**.
For complete, authoritative project rules, always refer to [.agent/rules/wallscan_ai_rules.md](file:///d:/FLUTTER/wallscan_ai/.agent/rules/wallscan_ai_rules.md).

---

## Project Summary

- **App:** WallScan AI (Android & iOS, Flutter & Dart)
- **Purpose:** AI-powered **visible** wall surface inspection.
- **MVP Scope:** Offline-first. **No Firebase** and **no authentication/login** in the initial MVP.

---

## Architecture & Stack

- **Clean Architecture** with a **feature-first** folder layout (`Presentation`, `Domain`, `Data` layers strictly separated).
- **State Management:** `BLoC` + `Equatable`. Keep business logic out of UI widgets.
- **Data Access:** Repository Pattern.
- **Core Stack:** Isar (local DB), `path_provider` (local file storage), Image Picker / Camera (wall capture), `pdf` (report generation).
- **Dependencies:** Do not add unnecessary packages.

---

## Coding & UI/UX Standards

- Follow **Effective Dart** and sound **null safety**.
- Write reusable widgets; avoid duplicated code.
- Implement explicit **loading**, **empty**, **success**, and **error** states.
- **Centralized ThemeData:** Never hardcode colors or typography in widgets—use the centralized dark navy and teal theme.
- Follow existing **Google Stitch** designs; keep layouts responsive; do not redesign approved screens without permission.

---

## AI Safety Rules (Strict)

- Never present fake/mock AI detection as real analysis.
- Clearly label any demo or sample results.
- Never claim to detect hidden wall damage, pipes, or electrical wiring.
- Never certify structural safety.

---

## Agent Workflow Checklist

1. **Inspect first:** Read existing code and `.agent/rules/wallscan_ai_rules.md` before making changes.
2. **Preserve working code:** Do not overwrite working features unnecessarily.
3. **Verify:** Run `flutter analyze` after every implementation and fix all errors/warnings before finishing.
4. **Cross-platform:** Ensure all changes remain compatible with both Android and iOS.
