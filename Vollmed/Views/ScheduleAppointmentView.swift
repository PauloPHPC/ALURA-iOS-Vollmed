//
//  ScheduleAppointmentView.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 20/03/2025.
//

import SwiftUI

struct ScheduleAppointmentView: View {
    let service = WebService()
    var specialistID: String
    var isRescheduleView: Bool
    var appoitmentID: String?
    
    var authManager = AuthenticationManager.shared

    @State private var selectedDate: Date = Date()
    @State private var showAlert: Bool = false
    @State private var isAppointmentScheduled: Bool = false

    init(
        specialistID: String,
        isRescheduleView: Bool = false,
        appointmentID: String? = nil
    ) {
        self.specialistID = specialistID
        self.isRescheduleView = isRescheduleView
        self.appoitmentID = appointmentID
    }

    func rescheduleAppointment() async {
        guard let appoitmentID else {
            print("Houve um erro ao obter o ID da consulta")
            return
        }

        do {
            if (try await service.rescheduleAppointment(
                appointmentID: appoitmentID,
                date: selectedDate.ConvertToString()
            )) != nil {
                isAppointmentScheduled = true
            } else {
                isAppointmentScheduled = false
            }
        } catch {
            print("Erro ao remarcar consulta \(error.localizedDescription)")
            isAppointmentScheduled = false

        }
    }

    @Environment(\.presentationMode) var presentationMode

    @MainActor
    func scheduleAppointment() async {
        guard let patientID = authManager.patientID else {
            return
        }
        do {
            let success =
                try await service.scheduleAppointment(
                    specialistID: specialistID,
                    patientID: patientID,
                    date: selectedDate.ConvertToString()
                ) != nil

            DispatchQueue.main.async {
                isAppointmentScheduled = success
                showAlert = true
            }

        } catch {
            DispatchQueue.main.async {
                isAppointmentScheduled = false
                showAlert = true
            }
            print("Erro ao agendar consulta: \(error.localizedDescription)")
        }
    }

    var body: some View {
        VStack {
            Text("Selecione a data e o horario da consulta")
                .font(.title3)
                .bold()
                .foregroundStyle(.accent)
                .multilineTextAlignment(.center)
                .padding(.top)

            DatePicker(
                "Escolha a data da consulta",
                selection: $selectedDate,
                in: Date.now...
            )
            .datePickerStyle(.graphical)

            Button {
                Task {
                    if isRescheduleView {
                        await rescheduleAppointment()
                    } else {
                        await scheduleAppointment()

                    }
                }
            } label: {
                ButtonView(
                    text: isRescheduleView
                        ? "Reagendar Consulta" : "Agendar Consulta"
                )
            }

        }
        .padding()
        .navigationTitle(
            Text(isRescheduleView ? "Reagendar Consulta" : "Agendar Consulta")
        )
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            UIDatePicker.appearance().minuteInterval = 15
        }
        .alert(
            isAppointmentScheduled ? "Sucesso!" : "Ops, algo deu errado!",
            isPresented: $showAlert,
            presenting: isAppointmentScheduled
        ) { _ in
            Button(
                action: {},
                label: {
                    Text("Ok")
                }
            )
        } message: { isScheduled in
            if isScheduled {
                Text(
                    "A consulta foi \(isRescheduleView ? "reagendada" : "agendada") com sucesso!"
                )
            } else {
                Text(
                    "Houve um erro ao agendar sua consulta. Por favor tente novamente ou entre em contato via telefone."
                )
            }
        }
    }
}

#Preview {
    ScheduleAppointmentView(specialistID: "123")
}
