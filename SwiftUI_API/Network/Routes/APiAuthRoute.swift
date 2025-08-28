//
//  APiAuthRoute.swift
//  SwiftUI_API
//
//  Created by Sandeep Kumar on 28/08/25.
//

enum APiAuthRoute: ApiRoute {
    case login(email: String?, password: String?)
    case comments(page: Int)
}

extension APiAuthRoute {
    var api: String {
        switch self {
        case .login:
            return "/auth/login"
            
        case .comments(let page):
//            return "/comments"
            return "/comments?_limit=\(LIMIT_PER_PAGE)&_page=\(page)"
        }
    }
}
