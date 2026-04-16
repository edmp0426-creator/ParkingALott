//
//  NotificacionesView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 29/03/26.
//

import SwiftUI

struct NotificacionesView: View {
    var body: some View {
        NavigationStack {
            VStack (alignment: .leading){
                Text("Recibir por correo electronico").font(.title3).padding()
                HStack {
                    Text("Recibir pagos").font(.title3)
                    Spacer()
                    NotificacionesSwitch()
                }.padding()
                Rectangle().frame(height: 1).padding([.leading, .trailing], 5)
                Spacer()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("Notificaciones").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
                    }
            }
    }
}
struct NotificacionesSwitch: View {
    @State private var isOn = true
    var body: some View {
        ZStack(alignment: isOn ? .trailing : .leading) {
                    
                    // Fondo
                    RoundedRectangle(cornerRadius: 25)
                        .fill(isOn ? Color.green.opacity(0.6) : Color.gray.opacity(0.4))
                        .frame(width: 60, height: 30)

                    // Círculo
                    Circle()
                        .fill(Color.white)
                        .frame(width: 25, height: 25)
                        .padding(5)
                }
                .onTapGesture {
                    withAnimation(.easeInOut) {
                        isOn.toggle()
                    }
                }
    }
}
#Preview {
    NotificacionesView()
}
