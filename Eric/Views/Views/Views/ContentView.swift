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
        }
    }
    
    // MARK: - Definición de funciones
    private func accionDeBoton(color: ButtonColor) {
        switch color {
        case .amarillo:
            print("Seleccionó el amarillo")
        case .azul:
            print("Seleccionó el azul")
        case .rojo:
            print("Seleccionó el rojo")
        }
    }
    
    func boton(color: ButtonColor) -> some View {
        Button(color.rawValue) {
            accionDeBoton(color: color)
        }
        .background(color.fondo)
    }
}

enum ButtonColor: String {
    case amarillo = "Amarillo"
    case azul = "Azul"
    case rojo = "Rojo"
    
    var fondo: Color {
        switch self {
        case .amarillo:
                .yellow
        case .azul:
                .blue
        case .rojo:
                .red
        }
    }
}

#Preview {
    ContentView()
}
