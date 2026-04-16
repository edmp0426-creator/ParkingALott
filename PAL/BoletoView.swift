//
//  BoletoView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 24/03/26.
//

import SwiftUI

struct BoletoView: View {
    var body: some View {
        NavigationStack {
            VStack {
                logoImage2()
                Text("Escanea el código de barras de tu boleto").font(.title2.bold()).multilineTextAlignment(.center).foregroundColor(.white)
                foto()
                ZStack {
                    VStack(spacing: 0) {
                        DropBox()
                        ButtonPagar()
                        ButtonAgregar()
                        ButtonCancelar()
                        bottomBar()
                    }.background(.blancoSec).cornerRadius(10)
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.black)
        }.toolbar(.hidden, for: .navigationBar)
    }
}
struct foto: View {
    var body: some View {
        Image("fotoframe")
            .resizable()
            .scaledToFit()
            .frame(height: 250)
    }
}
struct ButtonPagar: View {
    var body: some View {
        NavigationLink(destination: PagoBoletoView()){
            Text("Pagar boleto")
                .bold()
                .frame(maxWidth: .infinity, maxHeight: 50)
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15)
                .padding(10)
        }.toolbar(.hidden, for: .navigationBar)
    }
}
struct ButtonAgregar: View {
    var body: some View {
        NavigationLink(destination: {}){
            Text("Agregar más horas")
                .bold()
                .frame(maxWidth: .infinity, maxHeight: 50)
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15)
                .padding(10)
        }.toolbar(.hidden, for: .navigationBar)
    }
}
struct ButtonCancelar: View {
    var body: some View {
        NavigationLink(destination: {}){
            Text("Cancelar reserva")
                .bold()
                .frame(maxWidth: .infinity, maxHeight: 50)
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15)
                .padding(10)
        }.toolbar(.hidden, for: .navigationBar)
    }
}
struct DropBox: View {
    @State private var seleccion = "Nombre Estacionamiento"
    @State private var expanded = false
    let opciones = ["Estacionamiento 1", "Estacionamiento 2", "Estacionamiento 3"]
    var body: some View {
        VStack(spacing: 0) {
            Button(action: {
                withAnimation {
                    expanded.toggle()
                }
            }) {
                HStack {
                    Text(seleccion)
                        .foregroundColor(seleccion == "Nombre Estacionamiento" ? .gray: .black)
                    Spacer()
                    
                    Image(systemName: "chevron.down")
                        .rotationEffect(.degrees(expanded ? 180: 0))
                        .animation(.easeInOut, value: expanded)
                }
                .padding()
                .background(.white)
            }
            if expanded {
                VStack(spacing: 0) {
                    ForEach(opciones, id: \.self){opcion in
                        Text(opcion)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                seleccion == opcion ? Color.blue.opacity(0.1) : Color.clear
                            )
                            .onTapGesture {
                                withAnimation {
                                    seleccion = opcion
                                    expanded = false
                                }
                            }
                    }
                }
                .background(.white)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(.gray.opacity(0.3), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding()
    }
}
#Preview {
    BoletoView()
}
