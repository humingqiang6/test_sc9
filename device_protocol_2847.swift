import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Intenta conectar el dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Envía datos al dispositivo
    /// - Parameter data: Los datos a enviar
    /// - Returns: `true` si los datos se enviaron correctamente, `false` en caso contrario
    func sendData(_ data: Data) -> Bool
    
    /// Recibe datos del dispositivo
    /// - Returns: Los datos recibidos, o `nil` si no hay datos disponibles
    func receiveData() -> Data?
}