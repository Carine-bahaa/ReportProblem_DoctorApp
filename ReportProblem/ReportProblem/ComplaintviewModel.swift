//
//  ComplaintviewModel.swift
//  ReportProblem
//
//  Created by Abdulla Alaa on 13/08/2025.
//

import Foundation

class ComplaintviewModel:ObservableObject{
    
    @Published var name: String = "" {
          didSet {
              if !name.trimmingCharacters(in: .whitespaces).isEmpty {
                  nameError = nil
              }
          }
      }
      
      @Published var description: String = "" {
          didSet {
              if !description.trimmingCharacters(in: .whitespaces).isEmpty {
                  descriptionError = nil
              }
          }
      }
      
 
      @Published var nameError: String? = nil
      @Published var descriptionError: String? = nil

    @Published var message: Message? = nil
    
    @Published var isLoading: Bool = false
    let reason: String = ""
    private let service = ComplaintService()
    
    var isValid: Bool{
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !description.trimmingCharacters(in: .whitespaces).isEmpty
    }
    
    func submitComplaint() {
        
        nameError = nil
        descriptionError = nil
               
             
               if name.trimmingCharacters(in: .whitespaces).isEmpty {
                   nameError = "Please enter your full name"
               }
               if description.trimmingCharacters(in: .whitespaces).isEmpty {
                   descriptionError = "Please enter your complaint details"
               }

        guard isValid else{
            return
        }
        
        isLoading = true
   
        service.SendComplaint(title: reason,description: description, name: name){ [weak self] result in
            DispatchQueue.main.async{
                self?.isLoading = false
                switch result{
                case .success(let complaint):
                    self?.message =  Message(text: "Complaint sent successfully!", type: .success)
                    self?.description = ""
                    self?.name = ""
                case .failure(let error):
                    self?.message = Message(text: error.localizedDescription , type: .error)
                }
            }
            
        }
    }
}

      
