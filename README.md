Eslahak — Home Maintenance Services & Technician Booking App
<p align="center">
  <strong>Connecting customers with trusted home-maintenance technicians in Egypt.</strong>
</p>Eslahak is a Flutter mobile application that brings customers and home-maintenance technicians together in one place. Customers can explore services, find technicians, submit service requests, chat, agree on the price and appointment, follow the job, and rate the technician after completion.

The app supports two connected experiences:
- Customer: discover technicians and manage service requests.
- Technician: manage the account, receive requests, send offers, and update job progress.
Project Information
Item	Details
Project	Eslahak
Type	Home Maintenance Services & Technician Booking App
Program	Digital Egypt Pioneers Initiative (DEPI) — Round 5
Executed by	Information Technology College (ITC)
Track	Cross Platform Mobile App Development
Group	SHR5_SWD8_S1
Team	Team 3
Supervisor	Eng. Salma Yehia
Date	December 2026
The Problem
Finding a reliable home-maintenance technician often depends on personal recommendations. Customers may not know the available technicians, the expected price, or the job status before the visit. Technicians also need a clear way to receive and manage customer requests.
Our Solution
Eslahak provides a shared platform where customers can find technicians and agree on service details before the visit. Both sides can follow the request until the work is completed.
How It Works
1. Choose a service — Browse the available home-maintenance categories.
2. Pick a technician — Explore technician profiles and compare relevant details.
3. Send a request — Describe the problem and provide the required visit details.
4. Chat and agree — Discuss the job and approve the proposed price and appointment.
5. Follow the job — Track updates to the request status.
6. Confirm and rate — Confirm completion and review the technician.
Key Features
- Customer registration and sign-in using email or Google.
- Technician registration and account review.
- Eight home-maintenance service categories.
- Technician search and filtering by service and area.
- Technician profiles, ratings, and customer reviews.
- Service requests with problem details and visit information.
- In-app chat after a request is accepted.
- Price, duration, and appointment proposals.
- Customer approval or rejection of a proposal.
- Order-status updates and in-app notifications.
- Customer confirmation and technician rating.
- Order lists, account editing, technician availability, and support messages.
- Arabic interface with right-to-left (RTL) layout.
Screens & Design
The Figma design contains 55 screens:
- 29 customer screens.
- 26 technician screens.
The interface uses a consistent design system, Cairo typography, Tabler icons, rounded cards, and a teal primary color.
Technologies Used
Area	Technologies
Mobile framework	Flutter
Programming language	Dart
State management	flutter_bloc (Cubit)
Authentication	Firebase Authentication, Google Sign-In
Database	Cloud Firestore
UI and typography	Material UI, google_fonts (Cairo)
Icons	Tabler Icons
Device features	image_picker, firebase_messaging
Design and prototype	Figma, HTML
Architecture Overview
The application is organised into layers:
1. Presentation: screens and reusable widgets for customers and technicians.
2. State Management: Cubits manage and provide application state.
3. Services & Repository: authentication, Firebase operations, requests, and data access.
4. Backend: Firebase Authentication, Google Sign-In, and Cloud Firestore real-time data.
Team Members & Contributions
#	Team Member	Role
1	Omar Kamal Abdelhamid	Team Leader · Lists & Account Screens
2	Nour Elsayed Mosleh	Design System & Final Integration
3	Ahd Elsaid Mahmoud	Order Details & Tracking
4	Mohamed Attia Mohamed	Technician Onboarding & Requests
5	Ahmed Osama Sabry	Agreement & Job Execution
Getting Started
Prerequisites
- Flutter SDK installed.
- Dart SDK (included with Flutter).
- Android Studio or VS Code.
- A Firebase project configured for the application.
Run Locally
1. Clone the repository:
   git clone <REPOSITORY_URL>
2. Open the project directory:
   cd <PROJECT_DIRECTORY>
3. Install the dependencies:
   flutter pub get
4. Configure Firebase for your target platform using the official FlutterFire setup instructions. Make sure the required Firebase configuration files are available in the project.
5. Run the application:
   flutter run
Note: Firebase configuration is required for features that use Authentication and Cloud Firestore. Do not commit private keys or sensitive configuration credentials to a public repository.

Project Status
The project demonstrates the main customer-to-technician order flow, from discovering a technician to completing and rating a service. The project booklet identifies the following items as future work:
- Uploading photos and identity images to cloud storage.
- Sorting technicians by rating.
- Automated Flutter tests.
- Push notifications and an admin screen for technician reviews.
- Testing with real customers and technicians.
- More service categories, in-app payments, and a commission model.
Project Links
- Figma Design: Eslahak — Figma
- Demo Video: Project Demo
Acknowledgements
We would like to thank Eng. Salma Yehia, the Information Technology College (ITC), and the Digital Egypt Pioneers Initiative (DEPI) for their guidance and support throughout this graduation project.
<p align="center">
  <strong>ESLAHAK — Making home maintenance easier.</strong><br>
  DEPI Round 5 · Cross Platform Mobile App Development · Team 3 · 2026
</p>
