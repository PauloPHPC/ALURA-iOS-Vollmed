//
//  ScheduleApointment.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 20/03/2025.
//

import Foundation

struct ScheduleApointmentResponse: Codable, Identifiable {
    let id: String
    let specialist: String
    let patient: String
    let date: String
    let resonToCancel: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case specialist = "especialista"
        case patient = "paciente"
        case date = "data"
        case resonToCancel = "motivoCancelamento"
    }
}

struct ScheduleApointmentRequest: Codable {
    let specialist: String
    let patient: String
    let date: String
    
    enum CodingKeys: String, CodingKey {
        case specialist = "especialista"
        case patient = "paciente"
        case date = "data"
    }
}
