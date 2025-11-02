//
//  EnemyDiceView.swift
//  MonsterMaker
//
//  Created by Breshears, Rob - CTC on 10/31/25.
//

import SwiftUI

struct EnemyDiceView: View {
    
    
    
    var body: some View {
        VStack {
            Image(systemName: "die.face.1.fill")
                .resizable()
                .frame(maxWidth: 100, maxHeight: 100)
                .aspectRatio(1, contentMode: .fit)
                .foregroundStyle(.black, .white)
            
        }
    }
}

#Preview {
    EnemyDiceView()
}
