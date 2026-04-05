//
//  DashboardViewModel.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import Combine

final class DashboardViewModel: ObservableObject {
    enum State {
        case loading
        case loaded(DashboardData)
        case error
    }
    
    @Published var state: State = .loading

    private let repository: DashboardRepository
    
    init(repository: DashboardRepository = DashboardRepositoryImpl()) {
        self.repository = repository
    }
    
    func fetchDashboardDetails() async {
        state = .loading
        do {
            let data = try await repository.fetchDashboard()
            state = .loaded(data)
        } catch {
            state = .error
        }
    }
}
