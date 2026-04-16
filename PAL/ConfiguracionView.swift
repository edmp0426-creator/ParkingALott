//
//  ConfiguracionView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 25/03/26.
//

import SwiftUI

struct ConfiguracionView: View {
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    NavigationLink(destination: {}) {
                        HStack {
                            Text("Idioma").font(.title3)
                            Spacer()
                            Text("Español").font(.title3).foregroundColor(.negroSec)
                        }
                    }
                    NavigationLink(destination: NotificacionesView()) {
                        Text("Notificaciones").font(.title3)
                    }
                    NavigationLink(destination: SesionesView()) {
                        Text("Sesiones activas").font(.title3)
                    }
                    NavigationLink(destination: EliminarCuentaview()) {
                        Text("Eliminar cuenta").font(.title3)
                    }
                }.scrollContentBackground(.hidden)
                Text("ParkingALotApp v1.00.1(0000)").foregroundColor(.negroSec).font(.system(size: 13))
                CerrarSesionButton()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Configuración").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
            }
        }
    }
}
struct CerrarSesionButton: View {
    var body: some View {
        NavigationLink(destination: loginView()) {
            Text("Cerrar sesión")
                .font(.title.bold())
                .frame(maxWidth: .infinity, maxHeight: 60)
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15)
                .padding([.bottom, .leading, .trailing], 10)
        }
    }
}
#Preview {
    ConfiguracionView()
}
