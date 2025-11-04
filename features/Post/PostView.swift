//
//  FetchaAPI.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

struct PostView: View {
    @State var viewModel: PostViewModel
    
    
    var body: some View {
        VStack {
            if let post = viewModel.post {
                Text("Post n°\(post.id)")
                Text(post.title)
                    .underline()
                    .bold()
                    .multilineTextAlignment(.center)
                
                Text(post.body)
            }
        }
        .padding()
        .task {
            await viewModel.fetchPost()
        }
    }
}

#Preview {
    PostView(viewModel: PostViewModel(id: 1))
}
