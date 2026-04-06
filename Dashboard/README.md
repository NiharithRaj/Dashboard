Dashboard App – Take Home Assignment

Overview:
This project implements a minimal dashboard interface that aggregates multiple product experiences into a single UI component. The dashboard displays recent fuel transactions, last charging session, and user offer, with the ability to navigate to detailed views.

The focus of this implementation is on:
    - Separation of concerns
    - MVVM design pattern
    - Created a unified UI component for multiple products (fuel, charging and offers)
    - Maintainability and scalability
    
Architecture:
The project follows a MVVM architecture with a lightweight approach to layering.

High-Level Flow:
View -> ViewModel -> Repository -> BundleService -> Model -> Mapper -> UI Model -> View

    •    View: DashboardView renders UI and handles user interactions and navigation.
    •    ViewModel: DashboardViewModel uses repository injection, making it testable with mocks.
    •    Repository: DashboardRepositoryImpl sources data from local JSON via BundleService.
    •    Mapper: Converts raw data models (DashboardData) into UI-friendly structures (DashboardViewData).
    •    Coordinator: Handles navigation and keeps routing logic separate from View and ViewModel.

Testability
    - ViewModel, Repository, and Mapper are testable via dependency injection and mocks.
     
Time Spent: 
    - Core functionality: 2 hours
    - UI layer: 1+ hours
    
