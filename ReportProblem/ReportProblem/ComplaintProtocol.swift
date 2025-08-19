//
//  ComplaintProtocol.swift
//  ReportProblem
//
//  Created by Abdulla Alaa on 19/08/2025.
//
import Foundation

struct Complaint : Identifiable,Codable{
    let id: UUID
    let title: String
    let description: String
    let name: String
}

protocol ComplaintProtocol{
    func SendComplaint(title: String,description: String, name: String , completion: @escaping (Result<Complaint,Error>)-> Void)
}

class ComplaintService: ComplaintProtocol{
    func SendComplaint(title: String, description: String, name: String, completion: @escaping (Result<Complaint, any Error>) -> Void) {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5){
            let complaint = Complaint(id: UUID(), title: title, description: description, name: name)
            completion(.success(complaint))
        }
        
    }
}
