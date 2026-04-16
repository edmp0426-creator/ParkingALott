//
//  PagoBoletoView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 25/03/26.
//

import SwiftUI

struct PagoBoletoView: View {
    var body: some View {
        NavigationStack {
            VStack {
                EstTotal()
                Rectangle().foregroundColor(.white).frame(height: 1)
                DatosPago()
                ZStack{
                    ResumenPago1()
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.black)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Pago de boleto").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.white))
            }
        }
    }
}
struct EstTotal: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Estacionamiento").font(.system(size: 14)).foregroundColor(Color.white)
                Spacer()
                Text("Total").font(.system(size: 14)).foregroundColor(Color.white)
            }.padding([.leading, .trailing], 5)
            HStack {
                Text("Park MX").font(.title2.bold()).foregroundColor(Color.white).padding(.top, 5)
                Spacer()
                Text("$00.00").font(.title2.bold()).foregroundColor(Color.white).padding(.top, 5)
            }.padding([.leading, .trailing], 5)
            Text("dd/mm/aaaa, 00:00 am").font(.system(size: 14)).frame(height: 40).foregroundColor(Color.white).padding([.leading, .trailing], 5)
        }
    }
}
struct DatosPago: View {
    var body: some View {
        HStack (spacing: 40){
            VStack {
                Text("Reserva").font(.system(size: 14)).foregroundColor(Color.white)
                Text("dd/mm/aaaa").font(.system(size: 14)).foregroundColor(Color.white)
                Text("00:00 am").font(.system(size: 14)).foregroundColor(Color.white)
            }
            VStack(spacing: 10) {
                Text("Entrada").font(.system(size: 14)).foregroundColor(Color.white)
                Text("00:00 am").font(.system(size: 14)).foregroundColor(Color.white)
            }
            VStack(spacing: 10) {
                Text("Salida").font(.system(size: 14)).foregroundColor(Color.white)
                Text("00:00 am").font(.system(size: 14)).foregroundColor(Color.white)
            }
            VStack(spacing: 10) {
                Text("Horas").font(.system(size: 14)).foregroundColor(Color.white)
                Text("0h:00m").font(.system(size: 14)).foregroundColor(Color.white)
            }
            
        }
    }
}
struct ResumenPago1: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Resumen").font(.system(size: 14).bold())
            HStack {
                VStack(alignment: .leading, spacing: 20){
                    Text("Estacionamieto").font(.system(size: 14))
                    Text("Boleto").font(.system(size: 14))
                    Text("Fecha").font(.system(size: 14))
                    Text("Penalización").font(.system(size: 14))
                    Text("Costo del estacionamineto").font(.system(size: 14))
                    Text("Costo por servicio").font(.system(size: 14))
                }.padding(5)
                Spacer()
                VStack(alignment: .trailing, spacing: 20) {
                    Text("Park MX").font(.system(size: 14))
                    Text("##########").font(.system(size: 14))
                    Text("dd/mm/aaaa").font(.system(size: 14))
                    Text("$00.00").font(.system(size: 14))
                    Text("$00.00").font(.system(size: 14))
                    Text("$00.00").font(.system(size: 14))
                }.padding(5)
            }
            Text("Los precios mostrados incluyen IVA").font(.system(size: 13)).foregroundColor(.negroSec)
            VStack {
                Rectangle().frame(height: 1)
                HStack {
                    logoTarjeta()
                    Text("visa *5538").font(.system(size: 14).bold())
                    Spacer()
                    Text("$00.00").padding([.leading, .trailing], 10).font(.system(size: 14).bold())
                    
                }
                Rectangle().frame(height: 1)
            }
            HStack {
                Text("Total").font(.system(size: 14)).bold()
                Spacer()
                Text("$00.00").font(.system(size: 14)).bold()
            }.padding([.leading, .trailing, .top], 5)
            buttonPagarBoleto()
        }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.white)
    }
}
struct buttonPagarBoleto: View {
    var body: some View {
        NavigationLink(destination: FacturaBoletoView()){
            Text("Pagar")
                .frame(maxWidth: .infinity, maxHeight: 50)
                .font(.title2)
                .bold()
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15)
                .padding([.bottom, .leading, .trailing], 10)
                .padding(10)
        }
    }
}
#Preview {
    PagoBoletoView()
}
