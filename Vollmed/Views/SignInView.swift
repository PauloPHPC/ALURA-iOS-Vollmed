//
//  SignInView.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 07/05/2025.
//

import SwiftUI

struct SignInView: View {

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showAlert: Bool = false
    @State private var isLoading: Bool = false
    
    var authManager = AuthenticationManager.shared

    let service = WebService()

    func login() async {
        isLoading = true
        defer {
            isLoading = false
        }

        do {
            if let response = try await service.loginPatient(
                email: email,
                password: password
            ) {
                authManager.saveToken(token: response.token)
                authManager.savePatientID(id: response.id)

            } else {
                showAlert = true
            }
        } catch {
            showAlert = true
            print(error)
        }
    }

    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 16) {

                Image(.logo)
                    .resizable()
                    .scaledToFit()
                    .frame(
                        maxWidth: .infinity,
                        maxHeight: 36,
                        alignment: .center
                    )

                Text("Ola")
                    .font(.title2)
                    .bold()
                    .foregroundStyle(.accent)

                TextComponentView(
                    text: "Preencha para acessar sua conta.",
                    color: .gray
                )
                .padding(.bottom)

                TextComponentView(text: "Email", color: .accent)

                TextFieldView(
                    placeholder: "Insira seu email",
                    textFieldType: .textField,
                    keyboardType: .emailAddress,
                    autoCorrection: false,
                    text: $email
                )

                TextComponentView(text: "Senha", color: .accent)

                TextFieldView(
                    placeholder: "Insira sua senha",
                    textFieldType: .secureField,
                    keyboardType: .default,
                    autoCorrection: false,
                    text: $password
                )

                Button {
                    Task {
                        await login()
                    }
                } label: {
                    ButtonView(text: "Entrar")
                }

                NavigationLink {
                    SignUpView()
                } label: {
                    Text("Ainda não possui uma conta? Cadastre-se")
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .center)
                }

            }
            .padding()
            .navigationBarBackButtonHidden()
            .alert("Ops, algo deu errado!", isPresented: $showAlert) {
                Button(action: {}) {
                    Text("OK")
                }
            } message: {
                Text(
                    "Houve um erro ao entrar na sua conta, por favor tente novamente ou cadastre-se."
                )
            }
            if isLoading {
                Color.black.opacity(0.5).edgesIgnoringSafeArea(.all)
                ProgressView("Loading")
                    .padding()
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                
                Color.clear.edgesIgnoringSafeArea(.all)
                    .allowsHitTesting(true)
            }
        }
    }
}

#Preview {
    SignInView()
}
