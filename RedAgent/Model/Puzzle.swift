//
//  Puzzle.swift
//  RedAgent
//
//  Created by Junaid on 16/05/2022.
//

import Foundation
struct Puzzle: Identifiable {
    
    let id = UUID()
    var missionNumber: String
    var missionName: String
    var imageName: String
    var details: String
    var hint1: String
    var hint2: String
    var hint3: String
    
    init(missionNumber: String,
         missionName: String,
         imageName: String,
         details: String = "",
         hint1: String = "",
         hint2: String = "",
         hint3: String = "") {
        self.missionNumber = missionNumber
        self.missionName = missionName
        self.imageName = imageName
        self.details = details
        self.hint1  =  hint1
        self.hint2 = hint2
        self.hint3 = hint3
    }

    static let puzzlesArray = [
        Puzzle(missionNumber: "1", missionName: "The Murderer", imageName: "Map1"),
        Puzzle(missionNumber: "2", missionName: "Locked", imageName: "Map2"),
        Puzzle(missionNumber: "3", missionName: "Get caught", imageName: "Map3")
    ]
    
}

class PuzzleViewModel : ObservableObject {
    @Published var puzzles: [Puzzle] = []
    @Published var selectedPuzzleID:UUID?

    func fetch() {
        puzzles = [
            Puzzle(missionNumber: "1",
                   missionName: "The Murderer",
                   imageName: "Map1",
                   details: "ณ เวลา 00:15 น. คุณได้รับสายจากบุคคลปริศนาให้มาสืบคดีที่บ้านของเขา แต่พอคุณถึงสถานที่นั้นกลับไม่มี คนอยู่เลย พร้อมกับห้องที่คุณอยู่ก็ถูกล็อคไม่สามารถออกไปไหนได้…",
                  hint1: "Hint : หนังสือพิมพ์ ฉันคิดว่าอาจจะมีคำใบ้อะไรอยู่ในนั้นก็ได้",
                  hint2: "Hint :  เราอาจจะต้องหาสายไฟหรือลวดอะไรบางอย่างมาทำให้วงจรไฟฟ้าใช้งานได้",
                  hint3: "Hint: บวกเลข"),
            Puzzle(missionNumber: "2",
                   missionName: "Locked",
                   imageName: "Map2",
                   details: "รอดมาได้แล้วสินะ.. ให้ตายเถอะ ยังจะต้องมาเจอเรื่อง บ้าๆแบบนี้อีกเหรอเนี่ย..",
                   hint1: "Hint : สายไฟ และ น้ำยาแอลกอฮอล์",
                   hint2: "Hint: กุญแจ",
                   hint3: "Hint : ช่องระบายอากาศ"),
            Puzzle(missionNumber: "3",
                   missionName: "Get caught",
                   imageName: "Map3",
                   details: "นี่สินะห้องลับที่มันเอาไว้วางแผน ว่าแต่คนร้ายมันหายไปไหนแล้ว..",
                   hint1: "Hint : เอกสารสำคัญ",
                   hint2: "Hint : First and second letters",
                   hint3: "Hint : หลังจากอ่านเอกสารของคนร้ายคุณก็ได้สังเกตเห็นชื่อของเขา แต่สัญญาณดันขัดข้องทำให้ไม่สามารถติดต่อได้กับ Agent สิ่งเดียวที่ทำได้คือการให้กำลังใจแล้วล่ะ!"
                  )
        ]

        selectedPuzzleID = puzzles[0].id
    }

    func seletedPuzzle(id: UUID?) -> Puzzle? {
        return puzzles.first(where: { $0.id == id })
    }
}
