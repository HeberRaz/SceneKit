//
//  ContentView.swift
//  Views
//
//  Created by Heber Alvarez on 06/11/26.
//

import SwiftUI

struct ContentView: View {
    // MARK: - Propiedades
    private enum Constants {
        static let selector = "Selecciono el "
    }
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
        print("\(Constants.selector) \(color.rawValue)")
    }
    
    func boton(color: ButtonColor) -> some View {
        ZStack {
            color.fondo // 1
            HStack { // 2
                color.icono
                Button(color.rawValue.capitalized) {
                    accionDeBoton(color: color)
                }
                .foregroundStyle(.black)
            }
        }
    }
}

enum ButtonColor: String {
    static let escrtitorio = "studentdesk"
    static let garabato = "scribble"
    static let pincel = "pencil.tip"
    static let titulacion = "graduationcap"
    
    case amarillo
    case azul
    case rojo
    case morado
    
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
            Image(systemName: ButtonColor.escrtitorio)
        case .azul:
            Image(systemName: ButtonColor.garabato)
        case .rojo:
            Image(systemName: ButtonColor.pincel)
        case .morado:
            Image(systemName: ButtonColor.titulacion)
        }
    }
}

#Preview {
    ContentView()
}
