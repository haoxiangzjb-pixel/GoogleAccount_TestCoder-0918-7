import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Conecta al dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: `true` si el dispositivo está disponible, `false` en caso contrario
    func isAvailable() -> Bool
}

// Ejemplo de implementación
class BluetoothDevice: ConnectableDevice {
    var isConnected: Bool = false
    let name: String
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        print("Conectando al dispositivo \(name)...")
        // Lógica de conexión
        isConnected = true
        return isConnected
    }
    
    func disconnect() -> Bool {
        print("Desconectando del dispositivo \(name)...")
        // Lógica de desconexión
        isConnected = false
        return !isConnected
    }
    
    func isAvailable() -> Bool {
        // Lógica para verificar disponibilidad
        return true
    }
}