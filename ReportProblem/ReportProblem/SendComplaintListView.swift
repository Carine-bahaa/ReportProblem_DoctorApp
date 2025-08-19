//
//  SendComplaintListView.swift
//  ReportProblem
//
//  Created by Abdulla Alaa on 12/08/2025.
//

import SwiftUI

struct SendComplaintListView: View {
   
    let complaintReasons = [
            "Incorrect Data",
            "Cannot Find a Service",
            "Other"
        ]
        
    var body: some View {
        NavigationView {
                       VStack(alignment: .leading, spacing: 0) {
                       
                          
                           VStack(alignment: .leading, spacing: 6) {
                               Spacer()
                                       .frame(height: 30)
                               Text("Complaint Reason")
                                   .font(.system(size: 24, weight: .bold))
                                   .foregroundColor(.white)
                               
                               Text("Please select reason for complaint to help you")
                                   .font(.system(size: 14))
                                   .foregroundColor(.white)
                           }
                           .padding(.horizontal)
                           .padding(.bottom, 25)
                           .frame(maxWidth: .infinity, alignment: .leading)
                           .padding(.top, UIApplication.shared.windows.first?.safeAreaInsets.top ?? 0)
                           .background(Color(red: 41/255, green: 31/255, blue: 108/255))
                          
                           
                           VStack(spacing: 15) {
                               ForEach(complaintReasons, id: \.self) { reason in
                                   NavigationLink(destination: ComplaintFormView(reason: reason)) {
                                       HStack {
                                           Text(reason)
                                               .font(.system(size: 18, weight: .bold))
                                               .foregroundColor(.black)
                                               
                                           Spacer()
                                               
                                           
                                           Image(systemName: "chevron.right")
                                               .foregroundColor(.gray)
                                       }
                                       .padding()
                                       .background(Color.white)
                                   }
                                   .buttonStyle(PlainButtonStyle())
                               }
                           }
                           .cornerRadius(10)
                           .padding(.horizontal)
                           .padding(.top, 20)
                           
                           Spacer()
                               
                       }
                       .background(Color(red: 243/255, green: 244/255, blue: 246/255))
                       .edgesIgnoringSafeArea(.top)
                      
                       
                   }
        .navigationBarHidden(true)
        
    }
    
    }

#Preview {
    SendComplaintListView()
}
