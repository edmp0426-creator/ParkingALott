//
//  SesionesView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 29/03/26.
//

import SwiftUI

struct SesionesView: View {
    var body: some View {
        NavigationStack {
            VStack {
                SeessionCard()
                Spacer()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("Sesiones activas").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
                    }
            }
    }
}
struct SeessionCard: View {
    var body: some View {
        VStack {
            Image(systemName: "iphone.gen1.badge.exclamationmark")
                .resizable()
                .scaledToFit()
                .frame(height: 50)
            Text("Dispositivo Movil")
                .bold()
            Text("Sessión Actual")
                .font(.system(size: 12))
                .foregroundColor(.gray)
            Button(action: {}, label: {
                        Text("Cerrar sesión")
                    .font(.system(size: 14))
                    .foregroundColor(.red)
                    .padding()
                    })
        }.frame(maxWidth: .infinity, maxHeight: 200).background(.gray.opacity(0.2)).cornerRadius(10).padding(10)
    }
}
#Preview {
    SesionesView()
}
