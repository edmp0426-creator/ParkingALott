//
//  CentroAyudaView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 29/03/26.
//

import SwiftUI

struct CentroAyudaView: View {
    var body: some View {
        NavigationStack {
            VStack {
                logoImage()
                CentroAyudaBuscador()
                ListadoCentroAyuda()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("Centro de ayuda").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
                    }
            }
    }
}
struct CentroAyudaBuscador: View {
    var body: some View {
        ZStack {
            VStack {
                BarraBuscadoraAyuda()
            }.frame(maxWidth: .infinity, maxHeight: 150).background(.azul).cornerRadius(10)
        }
    }
}
struct BarraBuscadoraAyuda: View {
    @FocusState var isFocused: Bool
    @State var search = ""
    var body: some View {
        ZStack (alignment: .leading){
            if search.isEmpty {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    Text("Buscar")
                        .foregroundColor(.gray)
                        .focused($isFocused)
                }.padding(.leading, 10)
            }
            TextField("", text: $search)
                .padding(10)
        }
        .frame(width: 380, height: 60)
        .background(Color(.systemGray6))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(isFocused ? Color.blue: Color.gray.opacity(0.3), lineWidth: 2)
        )
        .cornerRadius(8)
    }
}
struct ListadoCentroAyuda: View {
    var body: some View {
        List {
            CentroAyudaFicha()
            CentroAyudaFicha()
            CentroAyudaFicha()
            Text("Preguntas frecuentes").font(.title2.bold())
            CentroAyudaPreguntaFicha()
            CentroAyudaPreguntaFicha()
            CentroAyudaPreguntaFicha()
            CentroAyudaWhatsAppFicha()
        }.scrollContentBackground(.hidden)
    }
}
struct CentroAyudaFicha: View {
    var body: some View {
        NavigationLink(destination: {}) {
            VStack (alignment: .center){
                Text("Centro de ayuda").font(.title2).foregroundColor(.green).padding()
            }.frame(maxWidth: .infinity, maxHeight: 300)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.green, lineWidth: 1))
        }
    }
}
struct CentroAyudaPreguntaFicha: View {
    var body: some View {
        NavigationLink(destination: {}) {
            VStack (alignment: .center){
                Text("Aqui se mostraran las preguntas frecuentes sobre lo que sucede en el estacionamiento o el servicio.").font(.system(size: 12)).padding()
            }.frame(maxWidth: .infinity, maxHeight: 300)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.black, lineWidth: 1))
        }
    }
}
struct CentroAyudaWhatsAppFicha: View {
    var body: some View {
        NavigationLink(destination: {}) {
            HStack (alignment: .center){
                Image(systemName: "phone.circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
                    .foregroundColor(.white)
                Text("Asistencia por WhatsaPP").font(.title3.bold()).foregroundColor(.white).padding()
            }.frame(maxWidth: .infinity, maxHeight: 300)
                .background(.whatsapp).cornerRadius(10)
        }
    }
}
#Preview {
    CentroAyudaView()
}
