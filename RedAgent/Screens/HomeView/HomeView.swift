//
//  ContentView.swift
//  RedAgent
//
//  Created by Junaid on 14/05/2022.
//

import SwiftUI
import CollectionViewPagingLayout
struct HomeView: View {
    
    var options: ScaleTransformViewOptions {
        .layout(.linear)
    }
//   @StateObject var puzzles : [Puzzle] = [
//        Puzzle(missionNumber: "1", missionName: "The Murderer", imageName: "Map1"),
//        Puzzle(missionNumber: "2", missionName: "Locked", imageName: "Map2"),
//        Puzzle(missionNumber: "3", missionName: "Get caught", imageName: "Map3")
//    ]
    @StateObject var viewModel = PuzzleViewModel()
    @State private var selectedPuzzle: UUID?

    @StateObject var viewRouter: ViewRouter
    @State private var isDetailView = false
    var body: some View {
        ZStack {
            if isDetailView {
                    DetailView(viewRouter: ViewRouter(), id: viewModel.selectedPuzzleID, vm: viewModel, isDetailView: $isDetailView)
                        .transition(.asymmetric(insertion: .scale, removal: .opacity))
                        .preferredColorScheme(.dark)
            }
            else {
                Color("appBackground").edgesIgnoringSafeArea(.all)
                VStack(spacing: 20) {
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
                            .bold()
                    }

                    ScalePageView(viewModel.puzzles, selection: $viewModel.selectedPuzzleID) { eachPuzzle in
                        ImageEmbedGridView(puzzle: eachPuzzle) {
                            withAnimation {
                                isDetailView = true
                            }
                        }
                    }.options(options)
                        .pagePadding(
                            horizontal: .absolute(60)
                        )
                }.padding(.top)

            }
        }.onAppear{
            viewModel.fetch()
        }
    }
    
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            HomeView(viewRouter: ViewRouter()).preferredColorScheme(.light)
            HomeView(viewRouter: ViewRouter())
                .previewDevice("iPhone 13 Pro Max")
            HomeView(viewRouter: ViewRouter())
                .previewDevice("iPhone 13 mini")
        }
    }
}
