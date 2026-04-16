//
//  loginView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 24/03/26.
//

import SwiftUI

struct loginView: View {
    var body: some View {
        NavigationStack {
            VStack {
                logoImageLogin()
                VStack(spacing: 20) {
                    IngresarEmail()
                    IngresarPassword()
                }
                TienesCuenta()
                buttonIniciar()
                
            }
        }.toolbar(.hidden, for: .navigationBar)
    }
}
struct textfieldPrueba: View {
    @State var texto = ""
    var body: some View {
        ZStack (alignment: .leading){
            if texto.isEmpty {
                HStack {
                    Image(systemName: "person.fill")
                        .foregroundColor(.gray)
                    Text("Escribe tu Email")
                        .foregroundColor(.gray)
                }.padding(.leading, 10)
            }
            TextField("", text: $texto)
                .padding(10)
        }
        .frame(width: 360, height: 50)
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}
struct IngresarEmail: View {
    @State var user = ""
    var body: some View {
        ZStack (alignment: .leading){
            if user.isEmpty {
                HStack {
                    Image(systemName: "person.fill")
                        .foregroundColor(.gray)
                    Text("Ingresa nombre de usuario").font(.title3)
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
struct IngresarPassword: View {
    @State var password = ""
    var body: some View {
        ZStack (alignment: .leading){
            if password.isEmpty {
                HStack {
                    Image(systemName: "lock.fill")
                        .foregroundColor(.gray)
                    Text("Ingresa contraseña").font(.title3)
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
struct logoImageLogin: View {
    var body: some View {
        Image("logo3")
            .resizable()
            .scaledToFit()
            .frame(height: 300)
    }
}
struct TienesCuenta: View {
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Text("¿No tienes una cuenta?")
                NavigationLink(destination: NewAccountView()) {
                    Text("Crear cuenta").foregroundColor(.green)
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
struct buttonIniciar: View {
    var body: some View {
        NavigationLink(destination: Homeview()){
            Text("Iniciar sesión")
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
    loginView()
}
