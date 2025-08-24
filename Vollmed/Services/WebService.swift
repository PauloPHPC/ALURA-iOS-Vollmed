//
//  WebService.swift
//  Vollmed
//
//  Created by Giovanna Moeller on 12/09/23.
//

import UIKit

struct WebService {
    
    private let baseURL = "http://localhost:3000"
    var authManager = AuthenticationManager.shared
    
    
    /*Função para buscar todos os especialistas*/
    func getAllSpecialists() async  throws -> [Specialist]? {
        let endpoint = "\(baseURL)/especialista"
        
        guard let url = URL(string: endpoint) else {
            return nil
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let specialists = try JSONDecoder().decode([Specialist].self, from: data)
        
        return specialists
    }
    
    /*Função para fazer o download da imagem de perfil*/
    func downloadImage(from imageURL: String) async throws -> UIImage? {
        // Cria a constante para guardar a imagem em cache
        let imageCache = NSCache<NSString, UIImage>()
        
        guard let url = URL(string: imageURL) else {
            return nil
        }
        // se a imagem existir em cache, retorna essa imagem
        if let cachedImage = imageCache.object(forKey: imageURL as NSString) {
            return cachedImage
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        guard let image = UIImage(data: data) else {
            return nil
        }
        
        // salva a imagem em cache caso não exista
        imageCache.setObject(image, forKey: imageURL as NSString)
        
        
        return UIImage(data: data)
    }
    
    /*Função para buscar todos os appointments de um paciente
     Entrada: ID do Paciente
     */
    func getAllAppointmentFromPatient(patientID: String) async throws -> [Appointment]? {
        let endpoint = baseURL + "/paciente/" + patientID + "/consultas"
        
        guard let url = URL(string: endpoint) else {
            return nil
        }
        
        guard let token = authManager.token else {
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        let (data, _) = try await URLSession.shared.data(for: request)
        let appointments = try JSONDecoder().decode([Appointment].self, from: data)
        
        return appointments
    }
    
    
    /*Função para a marcação de um appointment
     Entrada: ID do especialista, ID do paciente, data*/
    func scheduleAppointment(specialistID: String,
                             patientID: String,
                             date: String) async throws -> ScheduleApointmentResponse? {
        let endpoint = "\(baseURL)/consulta"
        
        guard let url = URL(string: endpoint) else {
            return nil
        }
        
        guard let token = authManager.token else {
            return nil
        }
        
        let appointment = ScheduleApointmentRequest(specialist: specialistID, patient: patientID, date: date)
        
        let jsonData = try JSONEncoder().encode(appointment)
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.httpBody = jsonData
        
        let (data, _) = try await URLSession.shared.data(for: request)
        let appointmentResponse = try JSONDecoder().decode(ScheduleApointmentResponse.self, from: data)
        
        return appointmentResponse
    }
    
    func rescheduleAppointment(appointmentID: String, date: String) async throws -> ScheduleApointmentResponse? {
        let endpoint = "\(baseURL)/consulta/\(appointmentID)"
        
        guard let url = URL(string: endpoint) else {
            return nil
        }
        
        guard let token = authManager.token else {
            return nil
        }
        
        let requestData: [String: String] = ["data": date]
        
        let jsonData = try JSONSerialization.data(withJSONObject: requestData)
        
        var request = URLRequest(url: url)
        request.httpMethod = "PATCH"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.httpBody = jsonData
        
        let (data, _) = try await URLSession.shared.data(for: request)
        
        let appoitmentResponse = try JSONDecoder().decode(ScheduleApointmentResponse.self, from: data)
        
        return appoitmentResponse
    }
    
    func cancelAppointment(appointmentID: String, reasonToCancel: String) async throws -> Bool {
        let endpoint = baseURL + "/consulta/" + appointmentID
        
        guard let url = URL(string: endpoint) else {
            return false
        }
        
        guard let token = authManager.token else {
            return false
        }
        
        let requestData: [String: String] = ["motivoCancelamento": reasonToCancel]
        
        let jsonData = try JSONSerialization.data(withJSONObject: requestData)
        
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.httpBody = jsonData
        
        let (_, response) = try await URLSession.shared.data(for: request)
        
        if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
            return true
        }
        
        return false
    }
    
    func registerPatient(patient: Patient) async throws -> Patient? {
        let endpoint = baseURL + "/paciente"
        
        guard let url = URL(string: endpoint) else {
            print("erro na url")
            return nil
        }
        
        let jsonData = try JSONEncoder().encode(patient)
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = jsonData
        
        let (data, _) = try await URLSession.shared.data(for: request)
        
        print(String(data: data, encoding: .utf8) ?? "Resposta inválida")
        
        let patient = try JSONDecoder().decode(Patient.self, from: data)
        
        return patient
    }
    
    func loginPatient(email: String, password: String) async throws -> LoginResponse? {
        let endpoint = baseURL + "/auth/login"
        
        guard let url = URL(string: endpoint) else {
            print("erro na url")
            return nil
        }
        
        let loginRequest = LoginRequest(email: email, password: password)
        
        let jsonData = try JSONEncoder().encode(loginRequest)
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = jsonData
        
        let (data, _) = try await URLSession.shared.data(for: request)
        
        let loginResponse = try JSONDecoder().decode(LoginResponse.self, from: data)
        
        return loginResponse        
    }
    
    func logoutPatient() async throws -> Bool {
        let endpoint = baseURL + "/auth/logout"
        
        guard let url = URL(string: endpoint) else {
            return false
        }
        
        guard let token = authManager.token else {
            return false
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        let (_, response) = try await URLSession.shared.data(for: request)
        
        if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
            return true
        } else {
            return false
        }
    }
}
