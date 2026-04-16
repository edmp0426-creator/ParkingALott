//
//  Reserva.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 21/03/26.
//

import SwiftUI

struct Reserva: View {
    var body: some View {
        NavigationStack {
            VStack {
                logoImage2()
                Text("Gracias por su pago, su reserva sera aprobada en cualquier momento se le notificara.").font(Font.title.bold()).foregroundColor(Color.white).multilineTextAlignment(.center)
                HStack {
                    VStack(alignment: .leading) {
                        Text("Estacionamiento").font(.title3).foregroundColor(Color.white)
                        Text("Nombre Est.").font(.title.bold()).foregroundColor(Color.white).padding(.top, 5)
                        Text("dd/mm/aaaa, 00:00 am").font(.title3).frame(height: 40).foregroundColor(Color.white)
                    }.padding(5)
                    Spacer()
                    VStack(alignment: .trailing) {
                        Text("Total").font(.title3).foregroundColor(Color.white)
                        Text("$00.00").font(.title.bold()).foregroundColor(Color.white).padding(.top, 5)
                        Text("Pagado")
                            .font(.title3)
                            .frame(width: 100, height: 40)
                            .background(.gflag)
                            .foregroundColor(Color.white)
                            .cornerRadius(15)
                    }.padding(5)
                }
                Spacer()
                ZStack {
                    VStack(alignment: .leading){
                        Text("Resumen").font(.title3.bold())
                        HStack {
                            VStack(alignment: .leading, spacing: 10){
                                Text("Estacionamieto").font(.title3)
                                Text("Fecha").font(.title3)
                                Text("Costo de la reserva").font(.title3)
                            }.padding(5)
                            Spacer()
                            VStack(alignment: .trailing, spacing: 10) {
                                Text("Park MX").font(.title3)
                                Text("dd/mm/aaaa").font(.title3)
                                Text("$00.00").font(.title3)
                            }.padding(5)
                        }
                        Rectangle().frame(height: 20).foregroundColor(.white)
                        Text("Los precios mostrados incluyen IVA").foregroundColor(.negroSec)
                        Rectangle().frame(height: 1)
                        HStack {
                            logoTarjeta()
                            Text("visa *5538").font(.title3.bold())
                            Spacer()
                            Text("$00.00").padding([.leading, .trailing], 10).font(.title3.bold())
                            
                        }
                        Rectangle().frame(height: 1)
                        buttonCerrar()
                        
                    }
                }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.white).cornerRadius(20)
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.black)
        }.background(.primario).toolbar(.hidden, for: .navigationBar)
    }
}
struct logoImage2: View {
    var body: some View {
        Image("logo2")
            .resizable()
            .scaledToFit()
            .frame(height: 70)
    }
}
struct logoTarjeta: View {
    var body: some View {
        Image("visaLogo")
            .resizable()
            .scaledToFit()
            .frame(height: 30)
            .padding([.leading, .trailing], 10)
    }
}
struct buttonCerrar: View {
    var body: some View {
        NavigationLink(destination: Homeview()){
            Text("Cerrar")
                .frame(maxWidth: .infinity, maxHeight: 40)
                .background(.black)
                .foregroundColor(Color.white)
                .cornerRadius(15)
                .padding([.bottom, .leading, .trailing], 10)
                .padding(10)
        }.toolbar(.hidden, for: .navigationBar)
    }
}
#Preview {
    Reserva()
}
