//
//  ContentView.swift
//  MonsterMaker
//
//  Created by Breshears, Rob - CTC on 10/31/25.
//

import SwiftUI

struct ContentView: View {
    
    @State var mypick: String = ""
    @State var enemyPick: Int = Int.random(in: 0...3)
    
    @State var begin: Bool = false
    @State var enemyNumberOfPips: Int = 1
    @State var numberOfPips: Int = 1
    @State var message: String = ""
    @State var myLevel: Int = 0
    @State var enemyLevel: Int = 0
    
    @State var red: [String] = ["red0", "red1", "red2"]
    @State var blue: [String] = ["blue0", "blue1", "blue2"]
    @State var green: [String] = ["green0", "green1", "green2"]
    @State var purple: [String] = ["purple0", "purple1", "purple2"]
    
    @State var enemies: [String] = [
        "red0",
        "blue0",
        "green0",
        "purple0"
    ]
    

    
    var body: some View {
        VStack {
            Text("Monster Bash")
                .foregroundStyle(.white)
                .font(.largeTitle.lowercaseSmallCaps())
            //DiceView()
            Text("Tap to Pick Your Monster")
                .foregroundStyle(.white)
            HStack {
                Image(red[0])
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                    .padding()
                    .onTapGesture {
                        mypick = red[0]
                    }
                Image(green[0])
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                    .padding()
                    .onTapGesture {
                        mypick = green[0]
                    }
            }
            HStack {
                Image(blue[0])
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                    .padding()
                    .onTapGesture {
                        mypick = blue[0]
                    }
                Image(purple[0])
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                    .padding()
                    .onTapGesture {
                        mypick = purple[0]
                    }
            }
            .padding()
            Text("You Picked")
                .foregroundStyle(.white)
            Image(mypick)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100, height: 100)
                .padding()
            
            Button {
                begin.toggle()
            } label: {
                Text("Let's Bash!")
            }
            .buttonStyle(.bordered)
            .tint(.red)

        }
        .fullScreenCover(isPresented: $begin, content: {
            VStack {
                Spacer()
                HStack {
                    VStack {
                        Image(mypick)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 100, height: 100)
                            .padding()
                        
                        Image(systemName: "die.face.\(numberOfPips)")
                            .resizable()
                            .frame(maxWidth: 100, maxHeight: 100)
                            .aspectRatio(1, contentMode: .fit)
                            .foregroundStyle(.white)
                    }
                    
                    VStack {
                        Image(enemies[enemyPick])
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 100, height: 100)
                            .padding()
                        
                        Image(systemName: "die.face.\(enemyNumberOfPips)")
                            .resizable()
                            .frame(maxWidth: 100, maxHeight: 100)
                            .aspectRatio(1, contentMode: .fit)
                            .foregroundStyle(.white)
                    }
                }
                .padding()
                Button("Roll") {
                    withAnimation{
                        numberOfPips = Int.random(in: 1...6)
                        enemyNumberOfPips = Int.random(in: 1...6)
                        if numberOfPips > enemyNumberOfPips {
                            message = "You Bashed!"
                            if mypick == red[0] {
                                mypick = red[1]
                            } else if mypick == red[1] {
                                mypick = red[2]
                            } else {
                                //
                            }
                        } else {
                            message = "You got Bashed!"
                            
                        }
                    }
                }
                .buttonStyle(.bordered)
                .tint(.white)
                Text(message)
                    .foregroundStyle(.white)
                    .font(.title.lowercaseSmallCaps())
                Spacer()
                Button {
                    begin.toggle()
                    mypick = ""
                    message = ""
                    numberOfPips = 1
                    enemyNumberOfPips = 1
                } label: {
                    Text("Play again")
                }
                .buttonStyle(.bordered)

            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.black)
        })
        
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
    }
}

#Preview {
    ContentView()
}
