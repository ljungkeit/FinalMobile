//
//  NotificationsView.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import SwiftUI

struct NotificationsView: View {

    @State private var viewModel = NotificationsViewModel()

    var body: some View {
        NavigationStack {
            Form {
                // MARK: Reminder Toggle
                Section {
                    Toggle("Daily Check-In Reminder", isOn: $viewModel.reminderEnabled)
                        .onChange(of: viewModel.reminderEnabled) {
                            viewModel.toggleReminder()
                        }
                } footer: {
                    Text("Sends a daily notification reminding you to mark yourself as safe.")
                }

                // MARK: Time Picker (only shown when enabled)
                if viewModel.reminderEnabled {
                    Section("Reminder Time") {
                        DatePicker(
                            "Time",
                            selection: $viewModel.selectedTime,
                            displayedComponents: .hourAndMinute
                        )
                        .datePickerStyle(.wheel)
                        .onChange(of: viewModel.selectedTime) {
                            viewModel.updateReminderTime()
                        }
                    }

                    Section("Reminder Message") {
                        TextField(
                            "Message",
                            text: $viewModel.reminderMessage,
                            axis: .vertical
                        )
                        .lineLimit(2...4)
                    }
                }

                // MARK: Confirmation feedback
                if let message = viewModel.confirmationMessage {
                    Section {
                        Label(message, systemImage: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                    }
                }
            }
            .navigationTitle("Notifications")
            .task {
                await viewModel.syncState()
            }
        }
    }
}
