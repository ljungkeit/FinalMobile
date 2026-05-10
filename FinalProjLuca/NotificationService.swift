//
//  NotificationService.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import Foundation
import UserNotifications

// Handles scheduling and cancelling local notifications.
class NotificationService {

    static let checkInReminderID = "checkin.reminder"

    // Schedules a daily repeating notification at the given hour and minute.
    func scheduleDailyReminder(hour: Int, minute: Int, message: String) {
        // Remove any existing reminder first
        cancelReminder()

        let content = UNMutableNotificationContent()
        content.title = "Emergency Check-In Reminder"
        content.body = message
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute

        // repeats: true makes this fire every day at the same time
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)

        let request = UNNotificationRequest(
            identifier: NotificationService.checkInReminderID,
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error {
                print("Failed to schedule notification: \(error)")
            } else {
                print("Daily reminder scheduled for \(hour):\(String(format: "%02d", minute))")
            }
        }
    }

    // Cancels the daily checkin reminder if one is scheduled.
    func cancelReminder() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: [NotificationService.checkInReminderID]
        )
    }

    // Checks whether a reminder is currently scheduled.
    func isReminderScheduled() async -> Bool {
        let pending = await UNUserNotificationCenter.current().pendingNotificationRequests()
        return pending.contains { $0.identifier == NotificationService.checkInReminderID }
    }
}
