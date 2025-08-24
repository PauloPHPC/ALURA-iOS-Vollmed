//
//  SignUpView.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 07/05/2025.
//

import SwiftUI

struct SignUpView: View {
    
    let service = WebService()

    @State private var name: String = ""
    @State private var email: String = ""
    @State private var cpf: String = ""
    @State private var phoneNumber: String = ""
    @State private var healthPlane: String = ""
    @State private var password: String = ""
    @State private var showAlert: Bool = false
    @State private var IsPatientRegistered: Bool = false
    @State private var navigateToSignInView: Bool = false
    

    let healthPlans: [String] = [
        "Amil", "Unimed", "Bradesco Saude", "SulAmerica", "Hapvida",
        "Notredame Intermedica", "São Francisco Saude", "Golden Cross",
        "Medial Saude", "America Saude", "Outro",
    ]

    init() {
        self.healthPlane = healthPlans[0]
    }
    
    func register() async {
        
        let patient = Patient(id: nil, cpf: cpf, name: name, email: email, password: password, phoneNumber: phoneNumber, healthPlan: healthPlane)
        
        do {
            if let _ = try await service.registerPatient(patient: patient) {
                IsPatientRegistered = true
            } else {
                IsPatientRegistered = false
            }
        } catch {
            IsPatientRegistered = false
            print(error)
        }
        showAlert = true
    }

    var body: some View {
        
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image(.logo)
                    .resizable()
                    .scaledToFit()
                    .frame(
                        maxWidth: .infinity,
                        maxHeight: 36,
                        alignment: .center
                    )
                
                TextComponentView(text: "Olá, Boas vindas!", color: .accent)
                
                TextComponentView(
                    text: "Insira seus dados para criar uma conta",
                    color: .gray
                )
                
                TextComponentView(text: "Nome", color: .accent)
                
                TextFieldView(
                    placeholder: "Insira seu nome completo",
                    textFieldType: .textField,
                    keyboardType: .default,
                    autoCorrection: false,
                    text: $name
                )
                
                TextComponentView(text: "Email", color: .accent)
                
                TextFieldView(
                    placeholder: "Insira seu E-mail",
                    textFieldType: .textField,
                    keyboardType: .emailAddress,
                    autoCorrection: false,
                    text: $email
                )
                
                TextComponentView(text: "CPF", color: .accent)
                
                TextFieldView(
                    placeholder: "Insira Seu CPF",
                    textFieldType: .textField,
                    keyboardType: .decimalPad,
                    autoCorrection: false,
                    text: $cpf
                )
                
                TextComponentView(text: "Telefone", color: .accent)
                
                TextFieldView(
                    placeholder: "Insira seu Telefone",
                    textFieldType: .textField,
                    keyboardType: .phonePad,
                    autoCorrection: false,
                    text: $phoneNumber
                )
                
                TextComponentView(text: "Senha", color: .accent)
                
                TextFieldView(
                    placeholder: "Insira sua senha",
                    textFieldType: .secureField,
                    keyboardType: .default,
                    autoCorrection: false,
                    text: $password
                )
                
                TextComponentView(
                    text: "Selecione seu plano de saúde",
                    color: .accent
                )
                
                Picker("Plano de Saude", selection: $healthPlane) {
                    ForEach(healthPlans, id: \.self) {
                        healthplan in
                        Text(healthplan)
                    }
                }
                
                Button {
                    Task {
                        await register()
                    }
                } label: {
                    ButtonView(text: "Cadastrar")
                }
                
                NavigationLink {
                    SignInView()
                } label: {
                    Text("Já possui uma conta? Faça o login!")
                }
                .bold()
                .foregroundStyle(.accent)
                .frame(maxWidth: .infinity, alignment: .center)
                
            }
        }
        .scrollIndicators(.hidden)
        .navigationBarBackButtonHidden()
        .padding()
        .alert(IsPatientRegistered ? "Sucesso!":"Erro", isPresented: $showAlert, presenting: $IsPatientRegistered) { _ in
            Button(action: {navigateToSignInView = true}, label: {Text("OK")})
        } message: { _ in
            if IsPatientRegistered {
                Text("Usuario cadastrado com sucesso")
            } else {
                Text("Houve um erro ao cadastrar o paciente")
            }
        }
        .navigationDestination(isPresented: $navigateToSignInView) {
            SignInView()
        }


    }

}

#Preview {
    SignUpView()
}
