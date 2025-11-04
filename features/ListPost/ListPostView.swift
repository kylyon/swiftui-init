//
//  ListPostView.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

struct ListPostView: View {
    @State var listPostViewModel: ListPostViewModel
    
    var body: some View {
        NavigationStack {
            if let posts = listPostViewModel.posts {
                List(posts) { post in
                    NavigationLink("\(post.id) - \(post.title)"){
                        PostView(viewModel: PostViewModel(id: post.id))
                    }
                }
                .navigationTitle("Liste des posts")
            }
        }
        
        .padding()
        .task {
            await listPostViewModel.fetchPosts()
        }
    }
}

#Preview {
    ListPostView(listPostViewModel: ListPostViewModel())
}
