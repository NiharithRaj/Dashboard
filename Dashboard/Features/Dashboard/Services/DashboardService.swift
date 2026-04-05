//
//  DashboardService.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import Foundation

protocol DashboardServiceProvider {
    func fetchDashboardData() async throws -> DashboardData
}

final class DashboardService: DashboardServiceProvider {
    private let bundleService: BundleService
    
    init(bundleService: BundleService) {
        self.bundleService = bundleService
    }
    
    func fetchDashboardData() async throws -> DashboardData {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return try await bundleService.load(fileName: "DashboardData", dateStrategy: .formatted(formatter))
    }
}
