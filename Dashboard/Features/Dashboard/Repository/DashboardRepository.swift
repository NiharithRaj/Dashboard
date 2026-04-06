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
    private let formatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()
    
    init(service: BundleServiceProvider = BundleService()) {
        self.service = service
    }
    
    func fetchDashboard() async throws -> DashboardData {
        try await service.load(fileName: "DashboardData", dateStrategy: .formatted(formatter))
    }
}
