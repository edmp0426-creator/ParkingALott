//
//  NewAccountView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 25/03/26.
//

import SwiftUI

struct NewAccountView: View {
    var body: some View {
        NavigationStack {
            VStack {
                logoImageLogin()
                VStack (spacing: 20){
                    Ingresarusuario()
                    IngresarNuevoEmail()
                    IngresarNuevaPassword()
                }
                YaTienesCuenta()
                buttonCrearCuanta()
            }
        }
    }
}
struct Ingresarusuario: View {
    @State var user = ""
    var body: some View {
        ZStack (alignment: .leading){
            if user.isEmpty {
                HStack {
                    Image(systemName: "person.fill")
                        .foregroundColor(.gray)
                    Text("Ingrese nombre de usario").font(.title3)
                        .foregroundColor(.gray)
                }.padding(.leading, 10)
            }
            TextField("", text: $user)
                .padding(10)
        }
        .frame(width: 360, height: 50)
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}
struct IngresarNuevoEmail: View {
    @State var user = ""
    var body: some View {
        ZStack (alignment: .leading){
            if user.isEmpty {
                HStack {
                    Image(systemName: "envelope.fill")
                        .foregroundColor(.gray)
                    Text("Ingresa email o teléfono").font(.title3)
                        .foregroundColor(.gray)
                }.padding(.leading, 10)
            }
            TextField("", text: $user)
                .padding(10)
        }
        .frame(width: 360, height: 50)
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}
struct IngresarNuevaPassword: View {
    @State var password = ""
    var body: some View {
        ZStack (alignment: .leading){
            if password.isEmpty {
                HStack {
                    Image(systemName: "lock.fill")
                        .foregroundColor(.gray)
                    Text("Ingresa nueva contraseña").font(.title3)
                        .foregroundColor(.gray)
                }.padding(.leading, 10)
            }
            SecureField("", text: $password)
                .padding(10)
        }
        .frame(width: 360, height: 50)
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}
struct YaTienesCuenta: View {
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Text("¿Ya tienes una cuenta?")
                NavigationLink(destination: loginView()) {
                    Text("Inicia sesión").foregroundColor(.green)
                }
            }
            Text("o")
            HStack(spacing: 40){
                Image("google")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                    .overlay(
                            Circle()
                                .stroke(Color.clear, lineWidth: 4)
                        )
                Image("microsoft")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                    .overlay(
                            Circle()
                                .stroke(Color.clear, lineWidth: 4)
                        )
                Image("applelog")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                    .overlay(
                            Circle()
                                .stroke(Color.clear, lineWidth: 4)
                        )
            }
        }.padding(20)
    }
}
struct buttonCrearCuanta: View {
    var body: some View {
        NavigationLink(destination: Homeview()){
            Text("Crear Cuenta")
                .font(.title2.bold())
                .frame(width: 200, height: 50)
            .background(.primario)
                .foregroundColor(Color.white)
                .cornerRadius(20)
                .padding([.bottom, .leading, .trailing], 10)
                .padding(10)
        }.toolbar(.hidden, for: .navigationBar)
    }
}
#Preview {
    NewAccountView()
}
