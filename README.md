
# Progress Tracker App (Flutter)

This is a full-featured Flutter application for tracking user progress on tasks and goals, built to interact with a Django REST Framework API.

## ✨ Features

-   **Authentication**: Secure user registration, login, and logout.
-   **JWT with Auto-Refresh**: Robust token management with automatic access token refreshing.
-   **Clean Architecture**: Built with Riverpod for state management and a service-oriented approach.
-   **Declarative Navigation**: Uses GoRouter for type-safe and declarative routing, including protected routes and nested navigation for tabs.
-   **Full CRUD for Goals**: Create, read, update, and delete personal goals.
-   **Progress Tracking**: Update and visualize the progress of each goal.
-   **Dashboard & Profile**: A home dashboard with a summary and a profile page with overall progress visualization.
-   **Modern UI**: Material 3 design with light and dark themes, loading indicators, and user feedback via SnackBars.
-   **UX Enhancements**: Includes Pull-to-Refresh, delete confirmations, and more.

## 🚀 Getting Started

### Backend Setup (Django)

1.  **Ensure your Django backend is running.**
2.  The API should expose the following endpoints:
    -   `/api/auth/register/` (POST)
    -   `/api/auth/login/` (POST)
    -   `/api/auth/token/refresh/` (POST)
    -   `/api/user/profile/` (GET, PUT)
    -   `/api/goals/` (GET, POST)
    -   `/api/goals/{id}/` (PUT, DELETE)
    -   `/api/progress/{goal_id}/` (PATCH)

### Frontend Setup (Flutter)

1.  **Install Flutter** on your machine if you haven't already.

2.  **Clone the repository:**
    ```sh
    git clone <your-repo-url>
    cd progress_tracker_app
    ```

3.  **Install dependencies:**
    ```sh
    flutter pub get
    ```

4.  **Configure the API endpoint:**
    Create a `.env` file in the root of the project directory. This file will store the base URL of your Django API.

    **`.env.example`**:
    ```
    API_BASE_URL=http://127.0.0.1:8000/api
    ```
    *Note for Android Emulators*: To connect to a server running on your localhost, use the IP `10.0.2.2` instead of `127.0.0.1`. So your `.env` file would look like this:
    ```
    API_BASE_URL=http://10.0.2.2:8000/api
    ```

5.  **Run the code generator:**
    This project uses code generation for models and providers. Run the following command to generate the necessary files:
    ```sh
    flutter pub run build_runner build --delete-conflicting-outputs
    ```
    *If you make changes to models or providers, you may need to run this command again.*

6.  **Run the app:**
    ```sh
    flutter run
    ```

