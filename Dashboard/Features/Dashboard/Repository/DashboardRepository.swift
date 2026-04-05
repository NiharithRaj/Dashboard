//
//  DashboardRepository.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import Foundation

protocol DashboardRepository {
    func fetchDashboard() async throws -> DashboardData
}

final class DashboardRepositoryImpl: DashboardRepository {
    private let service: BundleServiceProvider

    init(service: BundleServiceProvider = BundleService()) {
        self.service = service
    }
    
    func fetchDashboard() async throws -> DashboardData {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return try await service.load(fileName: "DashboardData", dateStrategy: .formatted(formatter))
    }
}
