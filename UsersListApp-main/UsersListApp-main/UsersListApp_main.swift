//
//  UsersListApp_main.swift
//  UsersListApp-main
//
//  Created by Mac on 23/03/26.
//

import SwiftUI

@main
struct UsersListApp_main: App {
    var body: some Scene {
        WindowGroup {
            let um = NetworkServices()
            UsersListView(viewModel: UserListViewModel(userService: um))
        }
    }
}
