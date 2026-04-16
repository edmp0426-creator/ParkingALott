//
//  TerminosCondicionesView.swift
//  PAL
//
//  Created by Diego Enrique Morales Peña on 29/03/26.
//

import SwiftUI

struct TerminosCondicionesView: View {
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    NavigationLink(destination: {}){
                       Text("Terminos y condiciones")
                    }
                    NavigationLink(destination: {}){
                       Text("Avisos de privacidad")
                    }
                }.scrollContentBackground(.hidden)
            }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(5).background(.blancoSec)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Terminos y condiciones").font(.system(size: 24, weight: .bold, design: .default)).foregroundColor(Color(.black))
            }
        }
    }
}

#Preview {
    TerminosCondicionesView()
}
