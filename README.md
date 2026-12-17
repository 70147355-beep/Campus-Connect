# Campus Connect

A university portal app for Android that brings a student’s academic, financial and campus services into one place.

**Course:** Mobile Application Development (CS02310), semester project
**University:** The University of Lahore
**Developer:** Muhammad Zaid

## Table of Contents

- [Overview](#overview)
- [Problem Statement](#problem-statement)
- [Objectives](#objectives)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Usage](#usage)
- [Security](#security)
- [Testing](#testing)
- [Limitations](#limitations)
- [Future Enhancements](#future-enhancements)

## Overview

Campus Connect gives students a single mobile app for everyday university tasks: checking academic information, showing a digital ID, paying fees and asking questions to an AI assistant.

## Problem Statement

Students often depend on separate websites, notice boards, physical cards and office visits to get routine work done. This costs time and makes important information easy to miss.

## Objectives

- Provide one secure access point for university services.
- Replace dependence on a physical student card with a virtual one.
- Simplify fee payment from a phone.
- Offer quick help through an AI student assistant.
- Keep the interface clear and easy to use.

## Features

### Secure Login
- Sign in with student credentials.
- Input validation and clear error messages.
- Password visibility toggle and password recovery.
- Session handling and logout.

### Student Dashboard
- Student profile summary.
- Quick access to all modules.
- Announcements and notices.

### Academic Portal
- Registered courses.
- Attendance.
- Timetable.
- Marks, results and CGPA.

### Virtual Student Card
- Digital card with name, registration number, program and photo.
- QR code for quick identity verification.

### Fee Payment
- View fee vouchers, due dates and payment status.
- Pay by credit or debit card.
- Payment history and receipts.

### AI Student Assistant
- Chat interface powered by the OpenAI API.
- Helps with study questions and guidance on using the portal.

## Tech Stack

| Layer | Technology |
|---|---|
| Platform | Android |
| IDE | Android Studio |
| Language | _[Java / Kotlin]_ |
| UI | _[XML layouts / Jetpack Compose]_ |
| Database | _[Firebase / SQLite / MySQL]_ |
| Authentication | _[Firebase Auth / custom API]_ |
| AI | OpenAI API |
| Payments | _[Payment gateway, test mode]_ |
| QR Code | _[Library, e.g. ZXing]_ |

## Architecture

```
Android App (UI)
      |
Application Logic
      |
      +-- Authentication
      +-- Database
      +-- Payment Gateway
      +-- Backend Server --> OpenAI API
```

## Project Structure

A suggested layout; adjust it to match the actual code.

```
CampusConnect/
├── app/
│   └── src/main/
│       ├── java/.../campusconnect/
│       │   ├── auth/
│       │   ├── dashboard/
│       │   ├── academics/
│       │   ├── studentcard/
│       │   ├── payments/
│       │   ├── assistant/
│       │   └── utils/
│       ├── res/
│       └── AndroidManifest.xml
├── build.gradle
└── README.md
```

## Getting Started

### Prerequisites
- Android Studio (recent stable version)
- Android SDK and an emulator or physical device
- An OpenAI API key, stored on the backend
- Test credentials for the payment gateway

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```
2. Open the project in Android Studio.
3. Wait for Gradle sync to finish.
4. Add the configuration for your database and backend.
5. Select a device and click **Run**.

## Usage

1. Log in with your student account.
2. Choose a module from the dashboard.
3. Open the virtual card to display your QR code.
4. Open the fee section to view vouchers and pay.
5. Ask the AI assistant a question.

## Security

- Keep API keys out of the app and the repository; route OpenAI requests through a backend.
- Never store full card numbers or CVV; let the payment gateway handle card data.
- Use HTTPS for all network requests.
- Store passwords only as secure hashes.
- Avoid putting sensitive personal data directly in the QR code.

## Testing

| Test case | Expected result |
|---|---|
| Login with valid credentials | Dashboard opens |
| Login with wrong password | Error message shown |
| Submit empty login fields | Validation message shown |
| Open virtual card | Card and QR code displayed |
| Pay with a test card | Status updates to paid |
| Ask the assistant a question | Relevant reply shown |
| No internet connection | Friendly error shown |

## Limitations

- Requires an internet connection for online services.
- Payments are intended for test mode in this academic project.
- AI answers may be inaccurate and should be verified.

## Future Enhancements

- Push notifications
- Library and transport modules
- Urdu language support
- Offline access to timetable and student card
