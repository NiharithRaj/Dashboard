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
        case loaded(DashboardViewData)
        case error(String)
    }
    
    @Published var state: State = .loading

    private let repository: DashboardRepository
    
    init(repository: DashboardRepository = DashboardRepositoryImpl()) {
        self.repository = repository
    }
    
    func fetchDashboardDetails() async {
        state = .loading
        try? await Task.sleep(nanoseconds: 3_000_000_000)

        do {
            let data = try await repository.fetchDashboard()
            let viewData = DashboardMapper.map(data)
            state = .loaded(viewData)
        } catch {
            state = .error("Something went wrong")
        }
    }
}
