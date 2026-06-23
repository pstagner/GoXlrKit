import Foundation
import os

extension GoXlr {
    /// Handles daemon status updates after a device is removed.
    public func handleDeviceDisconnected(serial: String) {
        Logger().info("GoXLR device disconnected: \(serial)")

        if device == serial {
            device = status?.data.status.mixers.first?.key ?? ""
        }

        NotificationCenter.default.post(
            name: .goXlrDeviceDisconnected,
            object: self,
            userInfo: [GoXlrNotificationKey.serial: serial]
        )

        if status?.data.status.mixers.isEmpty ?? true {
            handleAllDevicesDisconnected()
        }
    }

    /// Stops the daemon and notifies listeners when the last device goes away.
    public func handleAllDevicesDisconnected() {
        guard daemon.daemonStatus != .stopped else {
            return
        }

        Logger().info("All GoXLR devices disconnected — shutting down daemon")

        NotificationCenter.default.post(name: .goXlrAllDevicesDisconnected, object: self)
        daemonConnected = false
        stopObserving()
    }
}