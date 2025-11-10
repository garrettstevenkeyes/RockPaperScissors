//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Garrett Keyes on 11/9/25.
//

import SwiftUI

struct ContentView: View {
    let moves = ["Rock", "Paper", "Scissors"]
    @State private var currentChoice = ""
    @State private var shouldWin = false          // current round's instruction
    @State private var playerScore: Int = 0
    @State private var appMove: String = "Rock"   // current round's app move

    var body: some View {
        VStack(spacing: 24) {
            VStack {
                Text("Player score: \(playerScore)")
                Text("App move: \(appMove)")
                Text("Goal this round: \(shouldWin ? "WIN" : "LOSE")")
                    .fontWeight(.semibold)
            }

            Text("Choose a move!")

            HStack {
                ForEach(moves, id: \.self) { move in
                    Button {
                        currentChoice = move
                        checkResult()     // evaluate THIS round using current shouldWin/appMove
                        nextRound()       // prepare NEXT round (updates appMove + shouldWin shown in UI)
                    } label: {
                        Text(move)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
            }
        }
        .padding()
        .onAppear { nextRound(initial: true) }
    }

    // True if a beats b (Rock > Scissors, Paper > Rock, Scissors > Paper)
    func beats(_ a: String, _ b: String) -> Bool {
        switch (a, b) {
        case ("Rock", "Scissors"), ("Paper", "Rock"), ("Scissors", "Paper"):
            return true
        default:
            return false
        }
    }

    func checkResult() {
        guard !currentChoice.isEmpty else { return }

        let didSatisfy: Bool
        if shouldWin {
            // Player should beat the app's move
            didSatisfy = beats(currentChoice, appMove)
        } else {
            // Player should lose to the app's move (i.e., app beats player)
            didSatisfy = beats(appMove, currentChoice)
        }

        if didSatisfy {
            playerScore += 1
        } else {
            playerScore = max(0, playerScore - 1)
        }
    }

    func nextRound(initial: Bool = false) {
        // Choose the next app move
        appMove = moves.randomElement() ?? "Rock"
        // Flip the instruction only after scoring the prior round
        if !initial {
            shouldWin.toggle()
        }
    }
}


#Preview {
    ContentView()
}
