import Foundation

/// Protocolo que define el comportamiento básico de un dispositivo conectable.
protocol Conectable {
    /// Identificador único del dispositivo.
    var id: String { get }
    
    /// Nombre legible del dispositivo.
    var nombre: String { get }
    
    /// Indica si el dispositivo está actualmente conectado.
    var estaConectado: Bool { get }
    
    /// Intenta establecer una conexión con el dispositivo.
    /// - Returns:  si la conexión fue exitosa,  en caso contrario.
    func conectar() -> Bool
    
    /// Cierra la conexión con el dispositivo.
    func desconectar()
    
    /// Envía datos al dispositivo.
    /// - Parameter datos: Los datos a enviar.
    /// - Throws: Un error si el envío falla.
    func enviar(datos: Data) throws
    
    /// Recibe datos del dispositivo.
    /// - Returns: Los datos recibidos.
    /// - Throws: Un error si la recepción falla.
    func recibir() throws -> Data
}

/// Extensión por defecto para proporcionar una implementación básica de .
extension Conectable {
    func conectar() -> Bool {
        print("Intentando conectar a \(nombre)...")
        return true
    }
}

