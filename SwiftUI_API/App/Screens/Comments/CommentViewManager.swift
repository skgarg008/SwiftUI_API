//
//  CommentViewManager.swift
//  SwiftUI_API
//
//  Created by Sandeep Kumar on 28/08/25.
//
import Foundation

@MainActor
class CommentViewManager: ObservableObject {
    @Published var list: [Comment] = []
    @Published var currentPage: Int = 0
    @Published var hasMore = true
    @Published var loading = false
    
    //Load More
    func loadMore(_ last: Comment) {
        if loading || !hasMore  {
            return
        }
        if (list.last?.id == last.id) {
            loadData(false)
        }
        
    }
    
    //Load Comments
    func loadData(_ reset: Bool = true) {
        Task {
            print("loading - 1")
            loading = true
            do {
                let page = reset ? 1 : currentPage+1
                let objR = APiAuthRoute.comments(page: page)
                let comments: [Comment] = try await objR.request()
                
                currentPage = page
                hasMore = comments.count >= LIMIT_PER_PAGE
                list = (page == 1 ? [] : list) + comments
                
                print("Comments : ", comments.count)
                
            } catch (let error) {
                print("Error : ", error.localizedDescription)
            }
            loading = false
            print("loading - 2")
        }
    }
}
