import Foundation

public extension Notification.Name {
    /// Posted when a GoXLR device is removed from the daemon status (USB disconnect).
    static let goXlrDeviceDisconnected = Notification.Name("fr.adesky.GoXlrKit.deviceDisconnected")

    /// Posted when no GoXLR devices remain connected.
    static let goXlrAllDevicesDisconnected = Notification.Name("fr.adesky.GoXlrKit.allDevicesDisconnected")
}

public enum GoXlrNotificationKey {
    public static let serial = "serial"
}