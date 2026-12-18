<div align="center"><img src="https://img.shields.io/badge/ESLAHAK-Home%20Maintenance-176B70?style=for-the-badge&logo=homeassistant&logoColor=white" alt="Eslahak logo" />Eslahak
Home Maintenance Services & Technician Booking App
Find trusted technicians. Agree on the details. Follow every order.







DEPI Graduation Project · Round 5 · Team 3
</div>✦ About the Project
Eslahak is a cross-platform mobile application designed to make home maintenance easier and more reliable in Egypt. It connects customers with home-maintenance technicians through one platform where customers can discover technicians, request services, discuss the job, agree on price and appointment, and follow the order until completion.

The application provides two connected experiences:
- Customer App — Find technicians, request services, communicate, and track orders.
- Technician App — Manage a technician profile, receive requests, submit offers, and update job progress.
◈ The Challenge
Finding a reliable technician can depend on personal recommendations. Customers may not know who is available, how much a service will cost, or what is happening after submitting a request. Technicians also need a clear way to organise and follow customer requests.
◈ What Eslahak Provides
Eslahak brings the process into one place:
Discover	Request	Agree	Track
Find a suitable technician	Describe the maintenance issue	Confirm price and appointment	Follow the order status
✦ Main Features
- Account Management — Customer sign-up and sign-in using email or Google.
- Technician Registration — Submit technician information for account review.
- Service Categories — Browse eight home-maintenance service categories.
- Search & Filters — Find technicians by service and area, with price sorting.
- Technician Profiles — View profile information, ratings, and customer reviews.
- Service Requests — Submit the problem description and visit details.
- In-App Chat — Communicate after the technician accepts the request.
- Price Proposals — Technician suggests price, duration, and appointment; customer can approve or reject.
- Order Tracking — Follow status updates through the service lifecycle.
- Completion & Reviews — Confirm the completed service and rate the technician.
- Notifications & Support — Receive in-app updates and send support messages.
⟡ Application Design
The project design includes 55 Figma screens:
Customer Experience	Technician Experience
29 screens	26 screens
The interface is designed in Arabic with a right-to-left layout, a consistent visual system, Cairo typography, Tabler icons, rounded components, and a teal primary color.
<div align="center">
</div>⚙️ Tech Stack
Layer	Tools
Mobile Development	Flutter, Dart
State Management	flutter_bloc (Cubit)
Authentication	Firebase Authentication, Google Sign-In
Cloud Database	Cloud Firestore
UI & Typography	Material UI, Google Fonts (Cairo)
Icons	Tabler Icons
Device Features	image_picker, firebase_messaging
UI/UX & Prototype	Figma, HTML
⌘ Architecture
The application follows a layered structure to keep the code organised and easier to maintain.
Presentation Layer
       │
       ▼
State Management
   Cubit / flutter_bloc
       │
       ▼
Services & Repository
       │
       ▼
Firebase
(Authentication · Cloud Firestore)
- Presentation: Screens and reusable widgets for customers and technicians.
- State Management: Cubits handle application state and screen updates.
- Services & Repository: Handle authentication, requests, and data operations.
- Firebase: Provides authentication and real-time cloud data.
👥 Team
<div align="center">Member	Name	Responsibility
User 3	Omar Kamal Abdelhamid	Team Leader · Lists & Account Screens
User 1	Nour Elsayed Mosleh	Design System & Final Integration
User 2	Ahd Elsaid Mahmoud	Order Details & Tracking
User 4	Mohamed Attia Mohamed	Technician Onboarding & Requests
User 5	Ahmed Osama Sabry	Agreement & Job Execution
Supervised by Eng. Salma Yehia
</div>🚀 Getting Started
Requirements
Before running the project, make sure you have:
- Flutter SDK installed.
- Dart SDK (included with Flutter).
- Android Studio or Visual Studio Code.
- A configured Firebase project.
Installation
1. Clone the repository
git clone <REPOSITORY_URL>
2. Open the project folder
cd <PROJECT_DIRECTORY>
3. Install packages
flutter pub get
4. Configure Firebase

Set up Firebase for your target platform and add the required configuration files. Follow the official FlutterFire documentation.

5. Run the application
flutter run
Important: Firebase configuration is required for authentication and Firestore features. Never publish private keys or sensitive credentials in a public repository.

🧪 Testing
The project booklet documents 15 prototype flow checks, all of which passed. These checks covered registration, technician approval, service requests, privacy, order flow, proposals, completion, ratings, and exception handling.

Automated Flutter application tests are planned as a future improvement.
🛠️ Future Improvements
- Upload profile photos and identity images to cloud storage.
- Add technician sorting by rating.
- Complete automated Flutter tests.
- Add push notifications and an admin review screen.
- Conduct usability testing with real customers and technicians.
- Expand service categories and explore in-app payments.
🔗 Project Resources
<div align="center">

</div>🙏 Acknowledgements
We sincerely thank Eng. Salma Yehia, Information Technology College (ITC), and the Digital Egypt Pioneers Initiative (DEPI) for their guidance and support throughout this graduation project.
<div align="center">Built with care by Team 3

DEPI Round 5 · Cross Platform Mobile App Development · December 2026

Eslahak — Making home maintenance easier.
</div>
