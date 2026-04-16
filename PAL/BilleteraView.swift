//
//  BilleteraView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 25/03/26.
//

import SwiftUI

struct BilleteraView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 60){
                MisTarjetas()
                SaldoPrepago()
                Spacer()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("Billetera").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
                    }
            }
    }
}
struct MisTarjetas: View {
    var body: some View {
        List {
            HStack(spacing: 60) {
                Text("Mis Tarjetas").bold()
                Spacer()
                NavigationLink(destination: {}){
                    Text("Agregar").foregroundColor(.primario).bold()
                }
            }
            HStack{
                logoTarjeta()
                Text("*5538").font(.system(size: 18).bold())
                Spacer()
                Text("Predetermindada")
                    .foregroundColor(.white)
                    .font(.system(size: 15))
                    .frame(width: 150, height: 30)
                    .background(.gflag)
                    .cornerRadius(10)
            }
            HStack{
                logoTarjeta()
                Text("*1212").font(.system(size: 18).bold())
            }
            HStack{
                logoTarjeta()
                Text("*3030").font(.system(size: 18).bold())
            }
        }.scrollContentBackground(.hidden)
    }
}
struct SaldoPrepago: View {
    var body: some View {
        List {
            HStack(spacing: 44) {
                Text("Saldo prepago").bold()
                Spacer()
                NavigationLink(destination: {}){
                    Text("Recarga").foregroundColor(.primario).bold()
                }
            }
            HStack{
                Image(systemName: "creditcard")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 25)
                Text(" $0.00").font(.system(size: 18).bold())
            }
            NavigationLink(destination: {}) {
                Text("Ver Movimiento").font(.system(size: 18))
            }
            
        }.scrollContentBackground(.hidden)
    }
}
#Preview {
    BilleteraView()
}
