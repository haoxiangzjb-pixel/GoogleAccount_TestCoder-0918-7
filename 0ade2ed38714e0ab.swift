import Foundation

/// Protocolo para dispositivos que pueden establecer y gestionar conexiones.
protocol Conectable {
    /// Identificador único del dispositivo.
    var id: String { get }
    
    /// Nombre legible del dispositivo.
    var nombre: String { get }
    
    /// Indica si el dispositivo está actualmente conectado.
    var estaConectado: Bool { get }
    
    /// Intenta establecer una conexión con el dispositivo.
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario.
    func conectar() -> Bool
    
    /// Cierra la conexión activa con el dispositivo.
    func desconectar()
    
    /// Envía datos al dispositivo.
    /// - Parameter datos: Los datos a enviar.
    /// - Throws: Un error si el dispositivo no está conectado o falla el envío.
    func enviar(datos: Data) throws
    
    /// Recibe datos del dispositivo.
    /// - Returns: Los datos recibidos, o `nil` si no hay datos disponibles.
    func recibir() -> Data?
}

// Extensión con implementación por defecto opcional
extension Conectable {
    func conectar() -> Bool {
        print("Intentando conectar a \(nombre)...")
        // Implementación por defecto simulada
        return true
    }
}
