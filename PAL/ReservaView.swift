//
//  ReservaView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 23/03/26.
//

import SwiftUI

struct ReservaView: View {
    var body: some View {
        NavigationStack {
            VStack {
                logoImage()
                ReservasList()
                bottomBar()
            }
        }.toolbar(.hidden, for: .navigationBar)
    }
}
struct ReservasList: View {
    var body: some View {
        NavigationStack {
            List {
                Text("Proximas Reservas").font(.title2.bold())
                NavigationLink(destination: {}) {
                    ProximasReservas()
                }
                NavigationLink(destination: {}) {
                    ProximasReservas()
                }
                Text("Reservas").font(.title2.bold())
                NavigationLink(destination: {}) {
                    ReservasActuales()
                }
                NavigationLink(destination: {}) {
                    ReservasActuales()
                }
                NavigationLink(destination: {}) {
                    ReservasActuales()
                }
                Text("Reservas Anteriores").font(.title2.bold())
                NavigationLink(destination: {}) {
                    ReservasAnteriores()
                }
                NavigationLink(destination: {}) {
                    ReservasAnteriores()
                }
                NavigationLink(destination: {}) {
                    ReservasAnteriores()
                }
                
            }
        }
    }
}
struct ProximasReservas: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 30) {
            Text("00/00/00, Hora de Entrada: 00: 00 am").padding(.top, 5)
            Text("Estacionamiento").bold().padding(.bottom, 5)
        }.padding(5).frame(maxWidth: .infinity, maxHeight: 100).overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.black, lineWidth: 2))
    }
}
struct ReservasActuales: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 30) {
            Text("00/00/00, Hora de Entrada: 00: 00 am").padding(.top, 5)
            HStack(spacing: 70) {
                Text("Estacionamiento").bold()
                Text("En Curso").bold().foregroundColor(.gflag)
            }.padding(.bottom, 5)
        }.padding(5).frame(maxWidth: .infinity, maxHeight: 100).overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.black, lineWidth: 2))
    }
}
struct ReservasAnteriores: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 30) {
            HStack(spacing: 70) {
                Text("00/00/0000, 00:00 am")
                Text("Finalizado").bold().foregroundColor(.rflag)
            }.padding(.top, 5)
            Text("Estacionamiento").bold().padding(.bottom, 5)
        }.padding(5).frame(maxWidth: .infinity, maxHeight: 100).overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.black, lineWidth: 2))
    }
}
#Preview {
    ReservaView()
}
