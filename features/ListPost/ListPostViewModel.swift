//
//  ListPostViewModel.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

@Observable
class ListPostViewModel {
    
    var posts: [Post]?
    
    func fetchPosts() async {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else {return}
        
        do{
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {return}
            
            let decoded = try JSONDecoder().decode([Post].self, from: data)
            
            posts = decoded
        } catch {
            
        }
    }
}
