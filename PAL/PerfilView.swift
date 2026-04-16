//
//  PerfilView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 25/03/26.
//

import SwiftUI

struct PerfilView: View {
    var body: some View {
        NavigationStack {
            VStack (spacing: 60){
                FotoPerfil()
                DatosPerfil()
                EditarButton()
                Spacer()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("Perfil").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
                    }
            }
    }
}
struct FotoPerfil: View {
    var body: some View {
        VStack{
            ZStack {
                Circle().stroke().frame(width: 167, height: 167)
                Circle().foregroundColor(.orange).frame(width: 160, height: 160)
                Text("U").font(.title.bold()).foregroundColor(.white)
            }
            
        }
    }
}
struct DatosPerfil: View {
    var body: some View {
        VStack {
            HStack{
                Text("Nombre:").font(.title2.bold()).foregroundColor(.negroSec)
                Spacer()
                Text("Nombre Apellido").font(.title2)
            }.padding(5)
            Rectangle().frame(width: 350, height: 1)
            HStack{
                Text("Correo:").font(.title2.bold()).foregroundColor(.negroSec)
                Spacer()
                Text("username@mail.com").font(.title2)
            }.padding(5)
            Rectangle().frame(width: 350, height: 1)
            HStack{
                Text("Teléfono:").font(.title2.bold()).foregroundColor(.negroSec)
                Spacer()
                Text("+55 10 1010 101").font(.title2)
            }.padding(5)
            Rectangle().frame(width: 350, height: 1)
            HStack{
                Text("Género:").font(.title2.bold()).foregroundColor(.negroSec)
                Spacer()
                Text("Hombre/Mujer").font(.title2)
            }.padding(5)
            Rectangle().frame(width: 350, height: 1)
            HStack{
                Text("Cumpleaños:").font(.title2.bold()).foregroundColor(.negroSec)
                Spacer()
                Text("dd/mm/aaaa").font(.title2)
            }.padding(5)
            Rectangle().frame(width: 350, height: 1)
        }.padding()
    }
}
struct EditarButton: View {
    var body: some View {
        NavigationLink(destination: {}) {
            Text("Editar")
                .font(.title.bold())
                .frame(maxWidth: .infinity, maxHeight: 60)
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15).padding([.bottom, .leading, .trailing], 10)
        }
    }
}
#Preview {
    PerfilView()
}
