//
//  EmptyGridView.swift
//  RedAgent
//
//  Created by Junaid on 14/05/2022.
//

import SwiftUI

struct EmptyGridView: View {
    @State private var name = ""
    let id: UUID?
    var vm:PuzzleViewModel
    var imageName: String
    var body: some View {
        ZStack(alignment: .top) {            
            Image(imageName)
            .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 300, height: 450)
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack (alignment: .leading, spacing: 12){
                    Text(vm.seletedPuzzle(id: id)?.details ?? "")
                        .font(.custom("Inter-Bold", size: 22))

                        Text(vm.seletedPuzzle(id: id)?.hint1 ?? "")
                            .font(.custom("Inter-Bold", size: 22))


                    Text(vm.seletedPuzzle(id: id)?.hint2 ?? "")
                        .font(.custom("Inter-Bold", size: 22))

                    Text(vm.seletedPuzzle(id: id)?.hint3 ?? "")
                        .font(.custom("Inter-Bold", size: 22))



                }.padding(.horizontal)
            }.frame(width: 300,height: 420, alignment: .leading)
                .padding(.vertical)
            
        }.frame(width: 300,height: 420)
    }

}

struct EmptyGridView_Previews: PreviewProvider {
    static var previews: some View {
        EmptyGridView(id: UUID(), vm: PuzzleViewModel(), imageName: "scratch")
    }
}
