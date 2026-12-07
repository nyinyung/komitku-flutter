# Product Requirements Document (PRD) - QuickCheck / OneList (MVP)

## 1. Product Overview
* **Project Name:** komitku
* **Platform:** Android (Flutter)
* **Initial Target User:** Personal (Personal Utility / Solo Developer)
* **Core Concept:** A super-fast checklist application for one-off tasks or sessions organized into directories/categories, featuring an immersive, clean, and modern visual approach (based on Dark Nature / Glassmorphism UI style).

---

## 2. UI/UX Design Direction
Based on visual references (Dark Nature / Glassmorphism):
* **Primary Color Scheme:** Natural dark mode with a background gradient transitioning from misty slate sky to deep forest green and moss (`deep forest green` / `charcoal dark`) with botanical accents.
* **Glassmorphism Elements:** Directory cards, status panels, task items, and navigation bars utilize a translucent frosted glass effect with subtle glowing borders.
* **Progress Indicator:** A large percentage figure (e.g., `"96%"`) prominently displayed at the top with a session change indicator and a mini line chart (sparkline / wave chart) that responds to task progress.
* **Directory Cards:** A horizontal row of glass cards to quickly select task categories along with their individual progress percentages.
* **Minimalist Navigation:** A floating bottom navigation bar with 4 main icons and a thumb-friendly quick input field at the bottom area (*Zero Friction*).

---

## 3. Goals & Success Metrics
* **Access Speed (Zero Friction):** Users can open the app and start typing a checklist item in under 3 seconds.
* **Task Organization (Scalable Organization):** Large numbers of tasks can be separated into dedicated directories to keep lists concise.
* **Visual Clarity:** Overall and per-directory completion percentages stand out clearly through bold typography and high contrast.
* **Architectural Readiness:** Modular code structure for easy future scalability without compromising design aesthetics.

---

## 4. Core Features (MVP - Phase 1)

### [Feature 1] Active Checklist Sessions & Directories
* **Description:** The home screen displays task directory/category groupings (e.g., Work, Personal, Shopping) along with an *"All Tasks"* view option so users can separate lists by topic.
* **Acceptance Criteria:** Users can create, select, and delete directories, and view a filtered list of tasks corresponding to the active directory.

### [Feature 2] Progress Tracker (%) & Trend Chart
* **Description:** Displays a large completion percentage at the top of the screen along with a session change indicator and a dynamic wave chart (sparkline) tailored to the selected directory context.
* **Acceptance Criteria:** The calculation formula `(Completed Items / Total Items) * 100` instantly updates the numbers, directory cards, and chart peaks whenever an item is checked or added.

### [Feature 3] Item Management & Quick Input
* **Description:** Add, check off, edit (both text and moving directories), and delete items through responsive touch interactions.
* **Acceptance Criteria:** The quick input field is positioned in the lower screen area within easy one-handed reach (*thumb-friendly zone*) and immediately adds tasks to the active directory in `< 3 seconds`.

### [Feature 4] Session Reset / Complete
* **Description:** Options via the status bar or navigation to clear checked items or reset the entire list within the active directory when a session ends.
* **Acceptance Criteria:** Action feedback (toast) with an *Undo* option is provided to prevent accidental data loss.

### [Feature 5] Offline Local Storage
* **Description:** Stores all directory data, sessions, and checklist item statuses locally on the device without requiring an internet connection.
* **Acceptance Criteria:** Uses a local database (`Hive` or `Drift/SQLite`) implementing the *Repository Pattern* so data remains safe when the app is closed.

---

## 5. Technical Specifications & Architecture (Flutter)
* **Framework:** Flutter (Stable channel) with Material 3 Design
* **State Management:** Riverpod (`Riverpod Notifier`)
* **UI Packages:** Custom `BackdropFilter` for glassmorphism effects, and `CustomPainter` for lightweight sparkline charts.

### Modular Folder Structure
```text
lib/
├── core/           # Dark theme, nature color constants, % calculation utilities
├── data/           # Directory & Task models, Local Storage Repository
├── logic/          # Directory & checklist state management (Riverpod)
└── presentation/   # Screens & Widgets (DirectoryCard, GlassCard, ProgressHeader)
```
