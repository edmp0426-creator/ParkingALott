//
//  EliminarCuentaview.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 29/03/26.
//

import SwiftUI

struct EliminarCuentaview: View {
    var body: some View {
        NavigationStack {
            VStack (alignment: .leading){
                Text("Al continuar con esta solicitud, aceptas que el cierre de tu cuenta es permanente y no se podra reestablecer.").bold().padding(5)
                Text("No podrás acceder a tu cuenta ParkingALot y servicios asociados. Si más adelante decides volver a utilizar ParkingALot, necesitarás crear una nueva cuenta.").padding(5)
                HStack (){
                    Image(systemName: "arrow.right")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 40)
                    Text("Se eliminará todas tus tarjetas e información de métodos de pago.").padding(5)
                }
                Text("Recuerda que ParkingALot puede conservar cierta información después de que se elimine la cuenta, según lo requiera o permita la ley.").padding(5)
                Spacer()
                ButtonEliminarCuenta()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("Eliminar cuenta").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
                    }
            }
    }
}
struct ButtonEliminarCuenta: View {
    var body: some View {
        NavigationLink(destination: loginView()){
            Text("Eliminar cuenta")
                .font(.title2)
                .bold()
                .frame(maxWidth: .infinity, maxHeight: 50)
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15)
                .padding(10)
        }
    }
}
#Preview {
    EliminarCuentaview()
}
