//
//  UsersListApp_main.swift
//  UsersListApp-main
//
//  Created by Swapnil B on 09/03/26.
//

import Foundation
@MainActor
class UserListViewModel:ObservableObject,UsersListViewModelProtocol{
    
    @Published private(set) var loadingState:DataLoadingStates<[Users]> = .idle
    
    
    var userService: NetworkServiceProtocol
    init(userService: NetworkServiceProtocol) {
        self.userService = userService
    }
    
    
    func loadUsers() async {
        loadingState = .loading
        
        do {
            loadingState =  .loaded(try await userService.fetchUsers(url: APIEndpoints.getUsers, type: [Users].self))
        } catch{
            loadingState = .failure(error)
        }
    }
    
    
}
