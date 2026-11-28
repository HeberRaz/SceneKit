//
//  ContentView.swift
//  Views
//
//  Created by Heber Alvarez on 06/11/26.
//

import SwiftUI

struct ContentView: View {
    // MARK: - Propiedades
    var body: some View {
        VStack {
            boton(color: .amarillo)
            boton(color: .azul)
            boton(color: .rojo)
            boton(color: .morado)
        }
    }
    
    // MARK: - Definición de funciones
    private func accionDeBoton(color: ButtonColor) {
        print("Seleccionó el \(color.rawValue)")
    }
    
    func boton(color: ButtonColor) -> some View {
        ZStack {
            color.fondo // 1
            HStack { // 2
                color.icono
                Button(color.rawValue) {
                    accionDeBoton(color: color)
                }
                .foregroundStyle(.black)
            }
        }
    }
}

enum ButtonColor: String {
    case amarillo = "Amarillo"
    case azul = "Azul"
    case rojo = "Rojo"
    case morado = "Morado"
    
    var fondo: Color {
        switch self {
        case .amarillo:
                .yellow
        case .azul:
                .cyan
        case .rojo:
                .red
        case .morado:
                .purple
        }
    }
    var icono: Image {
        switch self {
        case .amarillo:
            Image(systemName: "studentdesk")
            
        case .azul:
            Image(systemName: "scribble")
            
        case .rojo:
            Image(systemName: "pencil.tip")
            
        case .morado:
            Image(systemName: "graduationcap")
            
        }
    }
}

#Preview {
    ContentView()
}
