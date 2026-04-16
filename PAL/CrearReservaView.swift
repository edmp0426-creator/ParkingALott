//
//  CrearReservaView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 21/03/26.
//

import SwiftUI

struct CrearReservaView: View {
    @State private var mostrarPago = false
    @State private var pagoCompletado = false
    var body: some View {
        NavigationStack {
            VStack {
                Image("estacionamiento")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 191)
                    .cornerRadius(10)
                    .padding([.top, .leading, .trailing], 10)
                
                VStack (alignment: .leading){
                    Text("Nombre de estacionamiento").font(.title)
                    Label("Dirección", systemImage: "mappin.and.ellipse").font(.title2)
                }
                
                FechaHora()
                VStack(alignment: .leading) {
                    Text("Zona ParkingALot").font(.title).bold().padding(5)
                    Text("Zona ParkingALot con su seguridad de poder dejar su vehiculo.").font(.title2).padding(.bottom)
                }.padding(5).background(.grisReserva).cornerRadius(10)
                HStack{
                    VStack(alignment: .leading){
                        Text("Precio").font(.title2)
                        Text("Estacionamineto").font(.title2)
                        Text("Total").font(.title2.bold())
                    }
                    Spacer()
                    VStack(alignment: .trailing){
                        Text("$0.00").font(.title2)
                        Text("$0.00").font(.title2)
                        Text("$0.00").font(.title2.bold())
                    }
                }.padding(5)
                Button(action: {
                    mostrarPago = true
                }){
                    Text("Confirmar Reserva")
                        .font(.title.bold())
                        .frame(maxWidth: .infinity, maxHeight: 60)
                        .background(.secundario)
                        .foregroundColor(Color.white)
                        .cornerRadius(15)
                        .padding([.bottom, .leading, .trailing], 10)
                }.padding([.top, .bottom], 5)
                
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
                .sheet(isPresented: $mostrarPago) {
                    MetodoPagoView(pagoCompletado: $pagoCompletado)
                        .presentationDetents([.height(260)])
                        .presentationDragIndicator(.visible)
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("Reserva").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
                    }
            }
        .navigationDestination(isPresented: $pagoCompletado){
            Reserva()
        }
        }
    }
}
struct confirmarReserva: View {
    var body: some View {
        NavigationLink(destination: Reserva()){
            Text("Confirmar Reserva")
                .font(.title.bold())
                .frame(maxWidth: .infinity, maxHeight: 60)
                .background(.secundario)
                .foregroundColor(Color.white)
                .cornerRadius(15).padding([.bottom, .leading, .trailing], 10)
        }.padding([.top, .bottom], 5)
    }
}

struct FechaHora: View {
    
    @State private var fechaSeleccionada = Date()
    @State private var mostrarFecha = false
    @State private var mostrarHora = false
    
    var body: some View {
        VStack(spacing: 16) {
            
            HStack(spacing: 12) {
                Button {
                    mostrarFecha.toggle()
                } label: {
                    InputCard(
                        title: "Fecha",
                        value: formatearFecha(fechaSeleccionada),
                        systemImage: "calendar"
                    )
                }
                Button {
                    mostrarHora.toggle()
                } label: {
                    InputCard(
                        title: "Hora",
                        value: formatearHora(fechaSeleccionada),
                        systemImage: "clock"
                    )
                }
            }
            if mostrarFecha {
                DatePicker(
                    "Selecciona fecha",
                    selection: $fechaSeleccionada,
                    displayedComponents: .date
                )
                .datePickerStyle(.graphical)
                .padding()
            }
            
            if mostrarHora {
                DatePicker(
                    "Selecciona hora",
                    selection: $fechaSeleccionada,
                    displayedComponents: .hourAndMinute
                )
                .datePickerStyle(.wheel)
                .padding()
            }
        }
        .padding(5)
    }
}
struct InputCard: View {
    var title: String
    var value: String
    var systemImage: String

    var body: some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundColor(.black)

            VStack(alignment: .leading) {
                Text(title)
                    .font(.title3)
                    .foregroundColor(.black)

                Text(value)
                    .font(.headline)
                    .foregroundColor(.black)
            }

            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(12)
    }
}
func formatearFecha(_ date: Date) -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "dd/MM/yyyy"
    return formatter.string(from: date)
}

func formatearHora(_ date: Date) -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "HH:mm"
    return formatter.string(from: date)
}
struct MetodoPagoView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var pagoCompletado: Bool
    var body: some View {
//        Capsule()
//            .frame(width: 40, height: 5)
//            .foregroundColor(.gray.opacity(0.5))
//            .padding(.top, 8)
        NavigationStack {
            VStack {
                HStack {
                    Text("Metododo de pago")
                        .font(.subheadline)
                    Spacer()
                    HStack(spacing: 6) {
                        Image(systemName: "creditcard.fill")
                        Text("*5566")
                    }
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
                .padding()
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                )
                
                Button(action: {
                    pagoCompletado = true
                    dismiss()
                }){
                    Text("Pagar")
                        .font(.title.bold())
                        .frame(maxWidth: .infinity, maxHeight: 60)
                        .background(.secundario)
                        .foregroundColor(Color.white)
                        .cornerRadius(15).padding([.bottom, .leading, .trailing], 10)
                }
            }
        }
    }
}
#Preview {
    CrearReservaView()
}
