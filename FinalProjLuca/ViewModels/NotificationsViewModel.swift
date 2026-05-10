//
//  NotificationsViewModel.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//

import Foundation

@Observable
class NotificationsViewModel {

    var reminderEnabled = false
    var selectedTime = Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: .now) ?? .now
    var reminderMessage = "Don't forget to check in and let your family know you're safe."
    var confirmationMessage: String? = nil

    private let service = NotificationService()

    // Called when the view appears — syncs toggle with actual scheduled state
    func syncState() async {
        reminderEnabled = await service.isReminderScheduled()
    }

    // Schedules or cancels the reminder based on toggle state
    func toggleReminder() {
        if reminderEnabled {
            let components = Calendar.current.dateComponents([.hour, .minute], from: selectedTime)
            let hour = components.hour ?? 9
            let minute = components.minute ?? 0
            service.scheduleDailyReminder(hour: hour, minute: minute, message: reminderMessage)
            confirmationMessage = "Reminder set for \(formattedTime(selectedTime)) daily."
        } else {
            service.cancelReminder()
            confirmationMessage = "Reminder cancelled."
        }
    }

    // when user changes the time while reminder is already on
    func updateReminderTime() {
        guard reminderEnabled else { return }
        toggleReminder()
    }

    func formattedTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}
