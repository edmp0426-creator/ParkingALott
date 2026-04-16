//
//  cuentaView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 23/03/26.
//

import SwiftUI

struct cuentaView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 50){
                HStack {
                    usuario()
                    Spacer()
                }.padding(10)
                buttonsCuenta()
                menuCuneta()
                bottomBar()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }.toolbar(.hidden, for: .navigationBar)
    }
}
struct usuario: View {
    var body: some View {
        HStack(spacing: 10){
            FotoPerfil1()
            VStack (alignment: .leading, spacing: 10){
                Text("User")
                    .font(.title2.bold())
                Text("+52 55-0000-000")
                    .font(.system(size: 14, weight: .regular, design: .default))
            }
        }
    }
}
struct buttonsCuenta: View {
    var body: some View {
        HStack(spacing: 40) {
            NavigationLink(destination: PerfilView()){
                VStack {
                    Image(systemName: "person")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                        .foregroundColor(.white)
                    Text("Perfil")
                        .font(.caption.bold())
                        .foregroundColor(.white)
                }.frame(maxWidth: 80, maxHeight: 80).background(.primario).cornerRadius(10)
            }.toolbar(.hidden, for: .navigationBar)
            NavigationLink(destination: {}){
                VStack {
                    Image(systemName: "document.badge.clock")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                        .foregroundColor(.white)
                    Text("Historial")
                        .font(.caption.bold())
                        .foregroundColor(.white)
                }.frame(maxWidth: 80, maxHeight: 80).background(.primario).cornerRadius(10)
            }.toolbar(.hidden, for: .navigationBar)
            NavigationLink(destination: CentroAyudaView()){
                VStack {
                    Image(systemName: "questionmark.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50).foregroundColor(.white)
                    Text("Ayuda")
                        .font(.caption.bold())
                        .foregroundColor(.white)
                }.frame(maxWidth: 80, maxHeight: 80).background(.primario).cornerRadius(10)
            }.toolbar(.hidden, for: .navigationBar)
        }.padding(5)
    }
}
struct menuCuneta: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink(destination: ConfiguracionView()) {
                    Label(" Configuración", systemImage: "gear").font(.title2.bold()).foregroundColor(.black)
                }
                NavigationLink(destination: ParkingOneView()) {
                    Label(" Parking One", systemImage: "medal.fill").font(.title2.bold()).foregroundColor(.black)
                }
                NavigationLink(destination: BilleteraView()) {
                    Label(" Billetera", systemImage: "wallet.bifold").font(.title2.bold()).foregroundColor(.black)
                }
                NavigationLink(destination: TerminosCondicionesView()) {
                    Label(" Terminos y Condiciones", systemImage: "person.badge.shield.checkmark").font(.title2.bold()).foregroundColor(.black)
                }
                NavigationLink(destination: loginView()) {
                    Label(" Cerrar Sesión", systemImage: "rectangle.portrait.and.arrow.forward").font(.title2.bold()).foregroundColor(.black)
                }
            }.scrollContentBackground(.hidden)
        }.toolbar(.hidden, for: .navigationBar)
    }
}
struct FotoPerfil1: View {
    var body: some View {
        VStack{
            ZStack {
                Circle().stroke().frame(width: 100, height: 100)
                Circle().foregroundColor(.orange).frame(width: 90, height: 90)
                Text("U").font(.title.bold()).foregroundColor(.white)
            }
            
        }
    }
}
#Preview {
    cuentaView()
}
