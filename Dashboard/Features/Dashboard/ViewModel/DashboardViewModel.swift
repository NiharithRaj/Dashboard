//
//  DashboardViewModel.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import Combine

final class DashboardViewModel: ObservableObject {
    private let repository: DashboardRepository
    
    init(repository: DashboardRepository = DashboardRepositoryImpl()) {
        self.repository = repository
    }
    
    func fetchDashboardData() async {
        do {
            let data = try await repository.fetchDashboard()
            print(data)
        } catch {
            
        }
    }
}
