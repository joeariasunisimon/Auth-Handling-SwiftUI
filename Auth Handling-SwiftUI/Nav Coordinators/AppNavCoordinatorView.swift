//
//  AppNavCoordinatorView.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import SwiftUI

struct AppNavCoordinatorView: View {

    @StateObject var coordinator: AppNavCoordinator = .init()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.rootView()
                .navigationBarTitleDisplayMode(.inline)
                .navigationDestination(for: ScreenPath.self) { path in
                    coordinator.viewForScreen(path)
                }
        }
    }
}

#Preview {
    AppNavCoordinatorView()
}
