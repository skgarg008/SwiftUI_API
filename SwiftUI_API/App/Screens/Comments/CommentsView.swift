//
//  ContentView.swift
//  SwiftUI_API
//
//  Created by Sandeep Kumar on 28/08/25.
//

import SwiftUI

struct CommentsView: View {
    @StateObject var viewModel = CommentViewManager()
    
    var body: some View {
        List {
            ForEach(viewModel.list, id: \.id) { item in
                Text(item.name ?? "")
                    .padding()
                    .onAppear {
                        viewModel.loadMore(item)
                    }
            }
            
            if (viewModel.loading) {
                HStack {
                    Spacer()
                    ProgressView().padding()
                    Spacer()
                }
            }
        }
        .refreshable {
            print("refreshablerefreshablerefreshable")
            viewModel.loadData()
        }
        .task {
            viewModel.loadData()
        }
    }
}

//#Preview {
//    CommentsView()
//}
