//
//  HomeView.swift
//  Vollmed
//
//  Created by Giovanna Moeller on 12/09/23.
//

import SwiftUI

struct HomeView: View {
    
    var viewModel = HomeViewModel(service: HomeNetworkingService(), authService: AuthenticationService())
    
    @State var specialists: [Specialist] = []
    @State private var isShowingSnackbar: Bool = false
    @State private var isFatchingData: Bool = true
    @State private var errorMessage: String = ""
    
    
    var body: some View {
        ZStack {
            ScrollView(showsIndicators: false) {
                VStack {
                    Image(.logo)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200)
                        .padding(.vertical, 32)
                    Text("Boas-vindas!")
                        .font(.title2)
                        .bold()
                        .foregroundStyle(Color(.lightBlue))
                    Text("Veja abaixo os especialistas da Vollmed disponíveis e marque já a sua consulta!")
                        .font(.title3)
                        .bold()
                        .foregroundStyle(.accent)
                        .multilineTextAlignment(.center)
                        .padding(.vertical, 16)
                    
                    if isFatchingData {
                        SkeletonView()
                    } else {
                        ForEach(specialists) { specialist in
                            SpecialistCardView(specialist: specialist)
                                .padding(.bottom, 8)
                        }
                        
                    }
                    
                    
                }
                .padding(.horizontal)
            }
            .padding(.top)
            .onAppear() {
                Task{
                    do {
                        isFatchingData = false
                        guard let response = try await viewModel.getSpecialists() else {
                            return
                        }
                        self.specialists = response
                    } catch {
                        isShowingSnackbar = true
                        let errorType = error as? RequestError
                        errorMessage = errorType?.customMessage ?? "Ops! Ocorreu um erro"
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task {
                            await viewModel.logout()
                        }
                    } label: {
                        HStack(spacing: 2) {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                            Text("Logout")
                        }
                    }

                }
            }
            if isShowingSnackbar {
                SnackBarErrorView(isShowing: $isShowingSnackbar, message: errorMessage)
            }
        }
    }
}

#Preview {
    HomeView()
}
