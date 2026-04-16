//
//  ParkingOneView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 25/03/26.
//

import SwiftUI

struct ParkingOneView: View {
    var body: some View {
        VStack {
            VStack(alignment: .leading, spacing: 10){
                Text("Descubre los beneficios de PARKING ONE").font(.title.bold())
                Text("$59.99 MXN al mes").font(.title2).foregroundColor(.negroSec)
            }
            HStack{
                Image(systemName: "person.badge.shield.checkmark")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 50)
                    .padding()
                Text("Acceso prioritario a reservas en horarios de alta demanda.")
            }.padding()
            HStack{
                Image(systemName: "percent")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 40)
                    .padding()
                Text("Hasta 10% de descuento en reservas seleccionadas.")
            }.padding()
            HStack{
                Image(systemName: "gift")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 50)
                    .padding()
                Text("Gana puntos en cada reserva y canjéalos por recompensas exclusivas.")
            }.padding()
            VStack(alignment: .center) {
                Button(action: {}){
                    Text("Obtener Parking One")
                        .font(.title2.bold())
                        .frame(width: 300, height: 50)
                        .background(.secundario)
                        .foregroundColor(Color.white)
                        .cornerRadius(20)
                        .padding([.bottom, .leading, .trailing], 10)
                        .padding(10)
                }
            }
        }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
    }
}

#Preview {
    ParkingOneView()
}
