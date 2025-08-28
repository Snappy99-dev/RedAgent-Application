//
//  DetailView.swift
//  RedAgent
//
//  Created by Junaid on 14/05/2022.
//

import SwiftUI

struct DetailView: View {
    @StateObject var viewRouter: ViewRouter
    let id: UUID?
    var vm:PuzzleViewModel
    @Binding var isDetailView: Bool
    var body: some View {
        ZStack {
            Color("appBackground").edgesIgnoringSafeArea(.all)
            VStack(spacing: 24) {
                VStack {
                    Image("protected_icon")
                        .resizable()
                        .frame(width: 30, height: 30)
                    
                    HStack(spacing: 0) {
                        Text("RED ")
                            .foregroundColor(.red)
                            .font(.custom("Inter-Bold", size: 24))
                        Text("AGENT")
                            .foregroundColor(.white)
                        .font(.custom("Inter-Bold", size: 24))
                        
                    }
                    
                    Text("Puzzle Manual ")
                        .foregroundColor(.white)
                        .font(.custom("Inter-Bold", size: 24))
                }
                
                // place your image name  in below view i.e EmptyGridView
                EmptyGridView(id: id, vm: vm, imageName: "scratch")
                Image("back")
                    .resizable()
                    .frame(width: 38, height: 38)
                    .padding(.bottom, 20)
                    .onTapGesture {
                        withAnimation {
                            isDetailView = false
//                            viewRouter.currentPage = .homePage
                            
                        }
                    }
            }.padding(.top)
        }
        
    }
}

struct DetailView_Previews: PreviewProvider {
    static var previews: some View {
        DetailView(viewRouter: ViewRouter(), id: UUID(), vm: PuzzleViewModel(), isDetailView: .constant(true))
    }
}
