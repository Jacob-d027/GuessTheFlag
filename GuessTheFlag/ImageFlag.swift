//
//  ImageFlag.swift
//  GuessTheFlag
//
//  Created by Jacob Davis on 3/12/25.
//

import SwiftUI

struct ImageFlag: View {
    @State var number: Int
    @Binding var countries: [String]
    
    var body: some View {
        Image(countries[number])
            .clipShape(.capsule)
            .shadow(radius: 5)
    }
}

//#Preview {
//    ImageFlag(number: Int.random(in: 0..<7), countries: ["E"])
//}
