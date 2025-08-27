//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Jacob Davis on 3/2/25.
//

import SwiftUI

enum FinalMessage: String {
    case perfect = "Perfect Score! Great Work!"
    case notBad = "Not bad! Keep going!"
    case youCanDoBetter = "You can do better! Try again!"
    case notQuiteRight = "Not quite right! Try again!"
    case abyssalFailure = "Abyssmal Failure!"
    case totalFailure = "You're a total failure! Try again!"
}

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Italy", "Spain", "UK", "Ukraine", "Poland", "US", "Nigeria", "Ireland"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    
    @State private var showingScore = false
    @State private var scoreTitle: String = ""
    @State private var score: Int = 0
    @State private var selectedAnswer: Int? = nil
    @State private var gameOver: Bool = false
    @State private var questionsAsked: Int = 1
    @State private var finalMessage: FinalMessage = .notQuiteRight
    
    var body: some View {
        ZStack {
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3)
                
            ], center: .top, startRadius: 200, endRadius: 700)
            .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                Text("Guess the Flag")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                
                VStack(spacing: 15) {
                    VStack {
                        Text("Tap the flag of")
                            .foregroundStyle(.secondary)
                            .font(.subheadline.weight(.heavy))
                        
                        Text(countries[correctAnswer])
                            .font(.largeTitle.weight(.semibold))
                    }
                    
                    ForEach(0..<3) { number in
                        Button {
                            flaggedTapped(number)
                        } label: {
                            ImageFlag(number: number, countries: $countries)
                        }
                        .onTapGesture {
                            
                        }
                    }
                    
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                    
                
                Spacer()
            }
            .padding()
        }
        .alert("\(scoreTitle)", isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            if scoreTitle == "Correct" {
                Text("Correct! Your score is now: \(score)")
            } else {
                Text("Wrong! That is the flag of \(countries[selectedAnswer ?? 0])")
            }
        
        }
        .alert("Game Over!", isPresented: $gameOver) {
            Button("OK", action: resetGame)
        } message: {
            Text("You have completed the game! Your final score is \(score) \n \(finalMessage.rawValue)")
        }
    }
    
    func flaggedTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
            score += 1
            
        } else {
            scoreTitle = "Wrong"
        }
        
        selectedAnswer = number
        showingScore = true
    }
    
    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
        
        if questionsAsked == 8 {
            switch score {
            case 0: finalMessage = .totalFailure
            case 1..<3: finalMessage = .abyssalFailure
            case 3..<5: finalMessage = .youCanDoBetter
            case 5..<8: finalMessage = .notBad
            case 8: finalMessage = .perfect
            default: finalMessage = .youCanDoBetter
            }
            gameOver = true
        }
        
        questionsAsked += 1
    }
 
    func resetGame() {
        selectedAnswer = nil
        score = 0
        countries.shuffle()
        scoreTitle = ""
        questionsAsked = 0
    }
    
}

#Preview {
    ContentView()
}
