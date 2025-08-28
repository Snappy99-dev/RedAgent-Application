//
//  MotherView.swift
//  RedAgent
//
//  Created by Junaid on 15/05/2022.
//

import Foundation
import SwiftUI

enum Page {
    case homePage
    case detailPage
}
struct MotherView: View {
    @StateObject var viewRouter: ViewRouter
    var body: some View {
        switch viewRouter.currentPage {
        case .homePage:
            HomeView(viewRouter: viewRouter).preferredColorScheme(.dark)
            
        case .detailPage:
//            DetailView(viewRouter: <#T##ViewRouter#>, id: <#T##UUID?#>, vm: <#T##PuzzleViewModel#>).preferredColorScheme(.dark)
//                .transition(.scale)
            Text("")
//            break
        }
    }
}
