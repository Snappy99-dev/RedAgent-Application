//
//  RedAgentApp.swift
//  RedAgent
//
//  Created by Junaid on 14/05/2022.
//

import SwiftUI

@main
struct RedAgentApp: App {
    @StateObject var viewRouter = ViewRouter()
    var body: some Scene {
        WindowGroup {
            MotherView(viewRouter: viewRouter)
        }
    }
}
