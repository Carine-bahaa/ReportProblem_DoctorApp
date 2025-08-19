//
//  ComplaintFormView.swift
//  ReportProblem
//
//  Created by Abdulla Alaa on 12/08/2025.
//

import SwiftUI

struct ComplaintFormView: View {
    let reason: String
    @StateObject private var viewModel = ComplaintviewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                
                VStack(spacing: 0) {
                    
                    // Header
                    VStack(alignment: .leading, spacing: 6) {
                        Text(reason)
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 25)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, UIApplication.shared.windows.first?.safeAreaInsets.top ?? 0)
                    .background(Color(red: 41/255, green: 31/255, blue: 108/255))
                    
                    // Form
                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {
                            
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Full Name")
                                    .font(.headline)
                                    .foregroundColor(.black)
                                
                                TextField("Enter your full name", text: $viewModel.name)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .cornerRadius(10)
                                
                                if let invalidName = viewModel.nameError {
                                    Text(invalidName)
                                        .foregroundColor(.red)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(15)
                            .shadow(radius: 2)
                            
                            VStack(alignment: .leading, spacing: 10) {
                                Text("What is your complaint")
                                    .font(.headline)
                                    .foregroundColor(.black)
                                Text("Please add your complaint details")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                TextEditor(text: $viewModel.description)
                                    .frame(height: 150)
                                    .padding(8)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(10)
                                
                                if let invalidDescription = viewModel.descriptionError {
                                    Text(invalidDescription)
                                        .foregroundColor(.red)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(15)
                            .shadow(radius: 2)
                            
                        
                            Button(action: {
                                viewModel.submitComplaint()
                            }) {
                                Text("Submit ")
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(viewModel.isValid
                                                ? Color(red: 41.0/255.0, green: 31.0/255.0, blue: 108.0/255.0)
                                                : Color.white
                                    )
                                    .foregroundColor(viewModel.isValid ? .white : .gray)
                                    .cornerRadius(10)
                                    .shadow(radius: 2)
                            }
                            
                           
                        }
                        .padding()
                    }
                    .background(Color(red: 243/255, green: 244/255, blue: 246/255))
                }
                .ignoresSafeArea(edges: .top)
                
            
                if let AppearMessage = viewModel.message {
                    MessageView(
                        message: AppearMessage,
                        onDismiss: {
                            viewModel.message = nil
                        },
                        onConfirm: {
                            viewModel.message = nil
                            dismiss()
                        }
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
    }
}


#Preview {
    ComplaintFormView(reason: "Incorrect Data")
}
