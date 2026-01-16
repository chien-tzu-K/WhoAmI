//
//  ContentView.swift
//  WhoAmI
//
//  Created by 孜 on 2026/1/12.
//

import SwiftUI
import AVFoundation

struct ContentView: View {

    @State private var showResult = false
    @State private var score = 0
    @State private var hasStarted = false
    
    //音樂
    @State private var player: AVAudioPlayer?
    

    var body: some View {
        ZStack {
            if showResult {
                resultPage
            } else if hasStarted {

                QuestionView(
                    showResult: $showResult,
                    score: $score
                )

            } else {
                startPage
            }
        }

    }

    var startPage: some View {
        ZStack {
            Color.pDarkBlue.ignoresSafeArea()

            VStack {
                Spacer()

                Image(.logo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250)

                Spacer()

                ZStack {
                    Image(.frame)
                    Image(.cover)
                }

                Spacer()

                Button {
                    player?.stop()
                    hasStarted = true
                } label: {
                    Text("？我？是？誰？")
                        .foregroundStyle(.pYellow)
                        .font(.system(size: 32, weight: .bold))
                        .padding([.leading, .trailing], 24)
                        .padding([.top, .bottom], 16)
                        .background(.pGreen)
                        .clipShape(Capsule())
                        .padding(12)

                }
                Spacer()
            }
        }
        .onAppear {
            if let url = Bundle.main.url(forResource: "bgm", withExtension: "mp3") {
                player = try? AVAudioPlayer(contentsOf: url)
                player?.numberOfLoops = -1 // 設定無限循環播放
                player?.play() // 開始播放
            }
        }
    }

    var resultPage: some View {
        ZStack {
            Color.pDarkBlue.ignoresSafeArea()

            VStack {
                Spacer()

                Image(.logo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250)

                Spacer()

                Text("您的總分：")
                    .foregroundStyle(.pYellow)
                    .font(.system(size: 32, weight: .bold))

                ZStack {
                    Image(.frame)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200)
                    Text("\(score)")
                        .foregroundStyle(.pYellow)
                        .font(.system(size: 32, weight: .bold))
                }

                Spacer()

                Button {
                    score = 0
                    showResult = false
                    hasStarted = true
                    player?.stop()
                } label: {
                    Text("PLAY AGAIN ! ")
                        .foregroundStyle(.pYellow)
                        .font(.system(size: 24, weight: .bold))
                        .padding([.leading, .trailing], 24)
                        .padding([.top, .bottom], 16)
                        .background(.pRed)
                        .clipShape(Capsule())
                        .padding(12)

                }
                Spacer()

            }
        }
        .onAppear {
            if let url = Bundle.main.url(forResource: "bgm", withExtension: "mp3") {
                player = try? AVAudioPlayer(contentsOf: url)
                player?.numberOfLoops = -1
                player?.play()
            }
        }
    }
}

#Preview {
    ContentView()
}
