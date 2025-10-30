import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var deviceName: String { get }
    
    /// ID único del dispositivo
    var deviceId: String { get }
    
    /// Intenta conectar el dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: `true` si el dispositivo está disponible para conexión, `false` en caso contrario
    func isAvailable() -> Bool
}

/// Extensión por defecto con implementación opcional
extension ConnectableDevice {
    func isAvailable() -> Bool {
        return !isConnected
    }
}