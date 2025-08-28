//
//  ImageEmbedGridView.swift
//  RedAgent
//
//  Created by Junaid on 14/05/2022.
//

import SwiftUI

struct ImageEmbedGridView: View {
    var puzzle: Puzzle
    var handler: () -> Void
    var body: some View {
        ZStack(alignment: .bottom) {
            Image(puzzle.imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 300, height: 450)
            VStack(alignment: .leading) {
                HStack(spacing: 0) {
                    Text("Mission ")
                        .foregroundColor(.white)
                        .font(.custom("Inter-Black", size: 24))
                    Text(puzzle.missionNumber)
                        .foregroundColor(.red)
                        .font(.custom("Inter-Black", size: 24))
                }  .padding(.leading, 28)
                
                
                
                Text(puzzle.missionName)
                    .foregroundColor(.white)
                    .font(.custom("Inter-Black", size: 24))
                    .padding(.leading, 28)
                
                Text("คุณได้รับข่าวมาว่ามีคดีฆาตกรรมเกิดขึ้น และจะต้องบุกเข้าไปเพื่อหาเบาะแส")
                    .multilineTextAlignment(.leading)
                    .foregroundColor(.white)
                    .font(.custom("Inter-Black", size: 24))
                    .padding(.leading, 36)
                    .padding(.trailing, 50)
                
                Spacer()
            }.padding(.top, 24)
            
            Image("next")
                .padding(.bottom, 20)
                .onTapGesture {
                    handler()
                }
            
        }.frame(width: 300,height: 450)
    }
}

struct ImageEmbedGridView_Previews: PreviewProvider {
    static var previews: some View {
        ImageEmbedGridView(puzzle: Puzzle(missionNumber: "1", missionName: "The Murderre", imageName: "Map1"), handler: {})
    }
}
