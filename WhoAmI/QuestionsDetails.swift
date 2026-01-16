//
//  Question.swift
//  WhoAmI
//
//  Created by 孜 on 2026/1/12.
//
import Foundation
//選擇
struct Choice: Identifiable {
    let id = UUID()
    let text: String
    let isCorrect: Bool
}

//題目
struct Question: Identifiable {
    let id = UUID()
    let questionImage: String
    let answerImage: String
    let choices: [Choice]
}

//每題問題
let EveryQuestion: [Question] = [
    Question(
        questionImage: "q1",
        answerImage: "a1",
        choices: [
            Choice(text: "傑尼龜", isCorrect: false),
            Choice(text: "噴火龍", isCorrect: false),
            Choice(text: "皮卡丘", isCorrect: true),
        ]
    ),

    Question(
        questionImage: "q2",
        answerImage: "a2",
        choices: [
            Choice(text: "皮卡丘", isCorrect: true),
            Choice(text: "妙蛙種子", isCorrect: false),
            Choice(text: "木守宮", isCorrect: false),
        ]
    ),

    Question(
        questionImage: "q3",
        answerImage: "a3",
        choices: [
            Choice(text: "霸王花", isCorrect: false),
            Choice(text: "皮卡丘", isCorrect: true),
            Choice(text: "花蓓蓓", isCorrect: false),
        ]
    ),

    Question(
        questionImage: "q4",
        answerImage: "a4",
        choices: [
            Choice(text: "波波", isCorrect: false),
            Choice(text: "灰灰", isCorrect: true),
            Choice(text: "皮卡丘", isCorrect: false),
        ]
    ),

]
