//
//  QuestionView.swift
//  WhoAmI
//
//  Created by 孜 on 2026/1/12.
//
import SwiftUI
import AVFoundation


struct QuestionView: View {
    @Binding var showResult : Bool
    @Binding var score :Int

    @State private var questions: [Question] = EveryQuestion
    @State private var currentQuestionIndex: Int = 0
    @State private var selectedChoice: Choice? = nil

    //music
    @State private var playOP : AVAudioPlayer?
    @State private var playED : AVAudioPlayer?
    @State private var playBGM : AVAudioPlayer?

    
    var currentQuestion: Question { questions[currentQuestionIndex] }

    var body: some View {

        let isLastQuestion = currentQuestionIndex == questions.count - 1

        ZStack {
            Color.pDarkBlue
                .containerRelativeFrame(.horizontal)
                .ignoresSafeArea()
            VStack {
                Spacer()

                HStack {
                    Image(.logo)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200)
                    Spacer()

                    ZStack {
                        Circle()
                            .foregroundStyle(.pRed)
                            .frame(width: 80, height: 80)
                        VStack {
                            Text("POINTS")
                            Text("\(score)")
                        }
                    }
                }.frame(height: 80)
                    .padding([.leading, .trailing], 28)
                    .padding([.top, .bottom], 24)
                Spacer()

                VStack {

                    ZStack {
                        
                        Image(.frame)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 400)

                            
                        Image(
                            selectedChoice == nil
                                ? currentQuestion.questionImage
                                : currentQuestion.answerImage
                        ).resizable()
                            .scaledToFit()
                            .frame(width: 150)

                    }
                    HStack {

                        Text("Q\(currentQuestionIndex+1).")
                            .font(.system(size: 40, weight: .bold))
                        VStack(alignment: .leading) {
                            Text("???")
                                .font(.system(size: 40))

                            Text("我是誰")
                                .font(.system(size: 28))
                        }

                    }.foregroundStyle(.pYellow)
                        .font(.system(size: 40))

                    VStack {

                        ForEach(currentQuestion.choices) { choice in
                            Button {
                                if selectedChoice == nil{
                                    if choice.isCorrect {
                                        score=score+50
                                    }else{
                                        score=score-100
                                    }}
                                selectedChoice = choice
// 音樂
                                playOP?.stop()
                                if let url = Bundle.main.url(forResource: "ending", withExtension: "mp3") {
                                    playED = try? AVAudioPlayer(contentsOf: url)
                                    playED?.play()}
                                

                            } label: {
                                Text("\(choice.text)")
                                    .foregroundStyle(.white)
                                    .padding([.leading, .trailing], 24)
                                    .padding([.top, .bottom], 12)
                                    .frame(maxWidth: .infinity)
                                    .background(
                                        Group {
                                            if selectedChoice == nil {
                                                Color.pGreen
                                            } else {
                                                if choice.isCorrect {
                                                    Color.pRed
                                                } else {
                                                    Color.gray
                                                }
                                            }
                                        }
                                    )
                                    .clipShape(Capsule())
                            }
                        }.padding([.leading, .trailing], 24)
                        
                        
                        
                        if selectedChoice != nil{
                            if !isLastQuestion {
                                Button {
                                    currentQuestionIndex += 1
                                    selectedChoice = nil
                                    
                                    
                                    playED?.stop()
                                    if let url = Bundle.main.url(forResource: "opening", withExtension: "mp3") {
                                        playOP = try? AVAudioPlayer(contentsOf: url)
                                        playOP?.play()}
                                    
                                    
                                    
                                } label: {
                                    Text("NEXT ")
                                        .foregroundStyle(.pDarkBlue)
                                        .padding([.leading, .trailing], 24)
                                        .padding([.top, .bottom], 12)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            Color.pYellow
                                        ).clipShape(Capsule())
                                        .padding([.leading, .trailing], 24)
                                }
                            } else {
                                Button {
                                    if selectedChoice == nil {
                                        showResult = false
                                        
                                    }else{
                                        showResult = true
                                        playED?.stop()
                                    }
                                } label: {
                                    Text("SHOW RESULTS")
                                        .foregroundStyle(.pDarkBlue)
                                        .padding([.leading, .trailing], 24)
                                        .padding([.top, .bottom], 12)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            Color.pYellow
                                        ).clipShape(Capsule())
                                        .padding([.leading, .trailing], 24)
                                    
                                }
                            }}
                        Spacer()

                    }
                }

            }
        }
        .onAppear {
            if let url = Bundle.main.url(forResource: "opening", withExtension: "mp3") {
                playOP = try? AVAudioPlayer(contentsOf: url)
                playOP?.play()
            }
        }
    }
    
}
    

#Preview {
    QuestionView(
        showResult: .constant(false),
        score: .constant(0)
    )
}
