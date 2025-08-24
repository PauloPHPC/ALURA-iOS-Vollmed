//
//  MyAppointmentView.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 26/03/2025.
//

import SwiftUI

struct MyAppointmentView: View {

    let service = WebService()
    
    var authManager = AuthenticationManager.shared
    
    @State private var appointments: [Appointment] = []
    
    func getAllAppointments() async {
        
        guard let patientID = authManager.patientID else {
            return
        }
        
        do {
            if let appointments = try await service.getAllAppointmentFromPatient(patientID: patientID) {
                self.appointments = appointments
            }
        } catch {
            print("Erro ao obter consultas: \(error)" )
        }
            
        }
    
    
    var body: some View {

        ScrollView() {
            ForEach(appointments) { appointment in
                SpecialistCardView(specialist: appointment.specialist, appointment: appointment)
            }
        }
        .navigationTitle("Minhas consultas")
        .navigationBarTitleDisplayMode(.large)
        .scrollIndicators(.hidden)
        .padding(.horizontal)
        .onAppear {
            Task {
                await getAllAppointments()
            }
        }

    }
}

#Preview {
    MyAppointmentView()
}
