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

struct DashboardService: DashboardServiceProvider {
    func fetchDashboardData() async throws -> DashboardData {
        if let url = Bundle.main.url(forResource: "DashboardData", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                let formatter = DateFormatter()
                formatter.dateFormat = "yyyy-MM-dd"
                decoder.dateDecodingStrategy = .formatted(formatter)
                return try decoder.decode(DashboardData.self, from: data)
            } catch {
                throw NSError(domain: "Parsing Error", code: -1)
            }
        } else {
            throw NSError(domain: "File Not found", code: -1)
        }
    }
}
