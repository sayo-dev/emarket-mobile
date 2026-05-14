# E-Market

A modern, feature-rich E-Commerce application built with Flutter, following Clean Architecture principles.

## Features

### Customer
- **Product Browsing**: Browse products with a modern grid layout and detailed views.
- **Cart Management**: Add items to cart, update quantities, and remove items.
- **Order Processing**: View order history, make payments, and track order status.
- **Skeleton Loading**: Smooth skeleton loading effects using Skeletonizer.

### Vendor
- **Vendor Dashboard**: Overview of earnings and performance.
- **Order Management**: Fulfill orders (Ship, Mark Delivered).
- **Product Management**: Create and manage products.

## Architecture

This project follows **Clean Architecture** principles to ensure maintainability, scalability, and testability.

- **Data Layer**: Handles API requests, local storage, and data mapping.
- **Presentation Layer**: UI components and state management using BLoC.

### State Management
- **BLoC**: Used for managing states across the application (e.g., `CartBloc`, `OrderBloc`, `VendorOrderBloc`).
- **Flutter Hooks**: Used for managing local state and lifecycles in widgets.

### Dependency Injection
- **GetIt** & **Injectable**: Used for centralized dependency injection.

## Tech Stack

- **Flutter**
- **State Management**: flutter_bloc, bloc
- **Networking**: Dio
- **DI**: get_it, injectable
- **UI Utilities**: flutter_screenutil, skeletonizer, font_awesome_flutter
- **Immutability**: freezed

## Getting Started

### Prerequisites
- Flutter SDK installed.
- Dart SDK installed.

### Installation

1. Clone the repository:
   ```bash
   git clone <repository_url>
   ```

2. Navigate to the project directory:
   ```bash
   cd emarket
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run code generation (for models and DI):
   ```bash
   dart run build_runner build
   ```

5. Run the app:
   ```bash
   flutter run
   ```

## Backend

The application communicates with a Spring Boot backend. Ensure the backend is running and the API base URL is correctly configured.
