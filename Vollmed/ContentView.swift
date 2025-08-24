//
//  ContentView.swift
//  Vollmed
//
//  Created by Giovanna Moeller on 12/09/23.
//

import SwiftUI

struct ContentView: View {

    @ObservedObject var authManager = AuthenticationManager.shared
    
    var body: some View {

        if authManager.token == nil {
            NavigationStack {
                SignInView()
            }
        } else {
            TabView {
                Tab("Home", systemImage: "house.fill") {
                    NavigationStack {
                        HomeView()
                    }
                }
                Tab("Minhas Consultas", systemImage: "calendar") {
                    NavigationStack {
                        MyAppointmentView()

                    }
                }

            }
        }

    }
}

#Preview {
    ContentView()
}
