# DocDoc App
[![Ask DeepWiki](https://devin.ai/assets/askdeepwiki.png)](https://deepwiki.com/MohamedAtyyia/DocDoc-App)

DocDoc is a comprehensive Flutter application designed for finding, scheduling, and managing medical appointments with doctors. It provides a seamless user experience from authentication to appointment booking and profile management.

## ✨ Features

-   **User Authentication**: Secure login and registration functionality.
-   **Doctor Discovery**: Browse doctors by specialty or view a complete list of all available doctors.
-   **Advanced Search**: Efficiently find doctors by name.
-   **Appointment Booking**: A streamlined, multi-step process to select a date, time, and appointment type (In-person, Video Call, or Phone Call).
-   **Detailed Doctor Profiles**: Access comprehensive information about doctors, including their specialization, description, working hours, location, and appointment fees.
-   **Appointment Management**: View a history of all upcoming and past appointments.
-   **Profile Management**: Users can easily view and update their personal profile information.
-   **Secure Logout**: Safely end the user session.

## 🏗️ Architecture

The application is built using a **Feature-Driven Architecture**, promoting modularity, scalability, and ease of maintenance. Each feature (e.g., authentication, booking) is self-contained with its own data, business logic, and UI layers.

-   **State Management**: Utilizes the **BLoC (Business Logic Component)** pattern with `flutter_bloc` and `bloc` for a predictable and robust state management solution.
-   **Dependency Injection**: Employs `get_it` to decouple services and repositories, making the codebase more testable and maintainable.
-   **Networking**: Handles all API communications using the `dio` package, with `pretty_dio_logger` for easy request/response logging and debugging.
-   **Routing**: A custom routing solution is implemented to manage navigation and argument passing between screens.
-   **Local Storage**: Uses `flutter_secure_storage` for securely storing sensitive data like authentication tokens and `shared_preferences` for non-sensitive data.

## 🛠️ Tech Stack & Key Libraries

-   **Framework**: Flutter
-   **State Management**: `flutter_bloc`, `bloc`, `bloc_concurrency`
-   **Networking**: `dio`, `pretty_dio_logger`
-   **Dependency Injection**: `get_it`
-   **Local Storage**: `flutter_secure_storage`, `shared_preferences`
-   **UI & Styling**: `flutter_screenutil`, `shimmer`, `skeletonizer`, `cached_network_image`, `flutter_svg`, `font_awesome_flutter`
-   **Utilities**: `dartz`, `equatable`, `url_launcher`

## 📁 Project Structure

The project's code is organized into a `core` directory for shared functionalities and a `Feature` directory for individual application features.

```
lib/
├── Feature/        # Contains all the app features
│   ├── auth/       # Authentication (login, register)
│   ├── booking/    # Appointment booking flow
│   ├── category/   # Doctor categories/specializations
│   ├── home/       # Main home screen
│   ├── my_appointment/ # User's scheduled appointments
│   ├── profile/    # User profile management
│   ├── search/     # Doctor search functionality
│   └── ...         # More features
│
├── core/           # Shared code, utilities, and services
│   ├── data/       # Core data handling (API service, local storage)
│   ├── router/     # App routing logic and configuration
│   ├── service/    # Core services (e.g., URL launcher)
│   ├── them/       # App theme and styling
│   ├── util/       # Utility classes, constants, extensions
│   └── widget/     # Common/shared widgets
│
└── main.dart       # Application entry point
```

## 🚀 Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

-   Flutter SDK: [Installation Guide](https://flutter.dev/docs/get-started/install)
-   An emulator or a physical device to run the app.

### Installation & Setup

1.  **Clone the repository:**
    ```sh
    git clone https://github.com/MohamedAtyyia/DocDoc-App.git
    ```
2.  **Navigate to the project directory:**
    ```sh
    cd docdoc-app
    ```
3.  **Install dependencies:**
    ```sh
    flutter pub get
    ```

### Running the Application

1.  **Run the app:**
    ```sh
    flutter run
    ```
The application connects to a live backend API hosted at `https://vcare.integration25.com/api/`. No additional API setup is required.
