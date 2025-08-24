//
//  CancelAppointementView.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 07/05/2025.
//

import SwiftUI

struct CancelAppointementView: View {
    
    var appoitmentID: String
    let service = WebService()
    
    @State private var reasonToCancel: String = ""
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    
    func cancelAppoitment() async {
        do {
            if try await service.cancelAppointment(appointmentID: appoitmentID, reasonToCancel: reasonToCancel) {
                alertMessage = "Consulta cancelada com sucesso!"
            } else {
                alertMessage = "Vazio"
            }
        } catch {
            alertMessage = "Não foi possível cancelar a consulta. Tente novamente mais tarde."
        }
        showAlert = true
    }
    
    var body: some View {
        
        VStack() {
            Text("Conte-nos o motivo de cancelamento da sua consulta")
                .font(.title3)
                .bold()
                .foregroundStyle(.accent)
                .padding(.top)
                .multilineTextAlignment(.center)
            
            TextEditor(text: $reasonToCancel)
                .padding()
                .font(.title3)
                .foregroundStyle(.accent)
                .scrollContentBackground(.hidden)
                .background(Color(.lightBlue).opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .frame(maxHeight: 300)
            
            Button {
                Task {
                    await cancelAppoitment()
                }
            } label: {
                ButtonView(text: "Cancelar Consulta", buttonType: .cancel)
            }


        }
        .padding()
        .navigationTitle("Cancelar Consulta")
        .navigationBarTitleDisplayMode(.large)
        .alert(isPresented: $showAlert) {
        Alert(title: Text("Atenção"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
        }
        
    }
}

#Preview {
    CancelAppointementView(appoitmentID: "123")
}
