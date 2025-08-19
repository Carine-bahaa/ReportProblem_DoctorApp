//
//  MessageView.swift
//  ReportProblem
//
//  Created by Abdulla Alaa on 19/08/2025.
//

import SwiftUI

enum messageType{
    case success
    case error
}

struct Message{
    let text: String
    let type: messageType
}

struct MessageView: View {
    @StateObject private var viewModel = ComplaintviewModel()
    let message: Message
    var onDismiss: () -> Void
    var onConfirm: () -> Void

    var body: some View {
           ZStack {
               // Dark semi-transparent background
               Color.black.opacity(0.4)
                   .ignoresSafeArea()

               // Centered box
               VStack(spacing: 20) {
                   Text(message.text)
                       .foregroundColor(.black)
                       .multilineTextAlignment(.center)
                       .padding()

                  if viewModel.isLoading {
                      ProgressView()
                   }
                   
                   if message.type == .success {
                       Button("Confirm") {
                           onConfirm()
                       }
                       .padding()
                       .frame(maxWidth: .infinity)
                       .background(Color.green)
                       .foregroundColor(.white)
                       .cornerRadius(10)
                   } else {
                       Button("Try Again") {
                           onDismiss()
                       }
                       .padding()
                       .frame(maxWidth: .infinity)
                       .background(Color.red)
                       .foregroundColor(.white)
                       .cornerRadius(10)
                   }
               }
               .padding()
               .background(Color.white)
               .cornerRadius(15)
               .shadow(radius: 10)
               .frame(maxWidth: 300)
           }
           .frame(maxWidth: .infinity, maxHeight: .infinity)
           .transition(.opacity.combined(with: .scale))
           .animation(.easeInOut, value: message.text)
       }
}



