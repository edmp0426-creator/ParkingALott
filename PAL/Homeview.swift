//
//  Homeview.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 21/03/26.
//

import SwiftUI
import MapKit

struct Homeview: View {
    @State var buscador = ""
    @State var position = MapCameraPosition.region(MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 19.69328, longitude: -99.2045688), span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
            )
        )
    var body: some View {
        NavigationStack {
            VStack{
                logoImage()
                Barrabuscadora()
                Map(position: $position).mapStyle(.hybrid(elevation: .realistic, showsTraffic: true)).cornerRadius(10)
                buttonAmplier()
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        fichaEstaciomiento()
                        fichaEstaciomiento()
                        fichaEstaciomiento()
                        fichaEstaciomiento()
                        
                    }.padding(5)
                }
                bottomBar()
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }.toolbar(.hidden, for: .navigationBar)
    }

}

struct logoImage: View {
    var body: some View {
        Image("logo1")
            .resizable()
            .scaledToFit()
            .frame(height: 65)
    }
}
struct estacionamientoimage: View {
    var body: some View {
        Image("estacionamiento")
            .resizable()
            .scaledToFit()
            .frame(width: 160, height: 110)
            .cornerRadius(10)
            .padding([.top, .leading, .trailing], 10)
    }
}
struct fichaEstaciomiento: View {
    var body: some View {
        VStack {
            estacionamientoimage()
            VStack(alignment: .leading){
                Text("Estacionamineto").bold().font(.title3)
                Label("6.7km", systemImage: "mappin.and.ellipse").font(.system(size: 13))
                Text("$20.00").bold()
            }.frame(width: 160)
            buttonReserva()
        }.background(.primario).cornerRadius(10)
    }
}
struct buttonReserva: View {
    var body: some View {
        NavigationLink(destination: CrearReservaView()){
            Text("Reserva")
                .frame(width: 160, height: 40)
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15)
                .padding([.bottom, .leading, .trailing], 10)
        }.background(.primario).toolbar(.hidden, for: .navigationBar)
    }
}
struct bottomBar: View {
    var body: some View {
        HStack(spacing: 45) {
            NavigationLink(destination: Homeview()){
                VStack {
                    Image(systemName: "house.fill").resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50).foregroundColor(.black)
                    Text("Home").font(.caption).foregroundColor(.black)
                }
            }.toolbar(.hidden, for: .navigationBar)
            NavigationLink(destination: ReservaView()){
                VStack {
                    Image(systemName: "calendar").resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50).foregroundColor(.black)
                    Text("Reserva").font(.caption).foregroundColor(.black)
                }
            }.toolbar(.hidden, for: .navigationBar)
            NavigationLink(destination: BoletoView()){
                VStack {
                    Image(systemName: "plus.viewfinder").resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50).foregroundColor(.black)
                    Text("Boleto").font(.caption).foregroundColor(.black)
                    }
            }.toolbar(.hidden, for: .navigationBar)
            NavigationLink(destination: cuentaView()){
                VStack {
                    Image(systemName: "person.fill").resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50).foregroundColor(.black)
                    Text("Perfil").font(.caption).foregroundColor(.black)
                    }
            }.toolbar(.hidden, for: .navigationBar)
            
        }.padding(5).frame(maxWidth: .infinity)
    }
}


struct buttonAmplier: View {
    var body: some View {
        Button(action: {}, label: {
            Rectangle().frame(width: 50, height: 10).cornerRadius(10).foregroundColor(.gray)
        })
    }
}
struct Barrabuscadora: View {
    @FocusState var isFocused: Bool
    @State var search = ""
    var body: some View {
        ZStack (alignment: .leading){
            if search.isEmpty {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    Text("Buscar Estacionamiento")
                        .foregroundColor(.gray)
                        .focused($isFocused)
                }.padding(.leading, 10)
            }
            TextField("", text: $search)
                .padding(10)
        }
        .frame(width: 380, height: 60)
        .background(Color(.systemGray6))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(isFocused ? Color.blue: Color.gray.opacity(0.3), lineWidth: 2)
        )
        .cornerRadius(8)
    }
}

#Preview {
    Homeview()
}
