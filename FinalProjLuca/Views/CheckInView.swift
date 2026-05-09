//
//  CheckInView.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import SwiftUI
import SwiftData

struct CheckInView: View {

    @Environment(\.modelContext) private var context

    // Gets all check ins, most recent first
    @Query(sort: \CheckIn.timestamp, order: .reverse) private var checkIns: [CheckIn]

    @State private var viewModel = CheckInViewModel()

    // The most recent check in
    private var latestCheckIn: CheckIn? { checkIns.first }

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {

                Spacer()
                VStack(spacing: 12) {
                    Image(systemName: latestCheckIn != nil ? "checkmark.shield.fill" : "shield.slash.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(latestCheckIn != nil ? .green : .secondary)

                    Text(latestCheckIn != nil ? "I Am Safe" : "Status Unknown")
                        .font(.largeTitle.bold())

                    if let checkIn = latestCheckIn {
                        Text("Checked in \(viewModel.formattedDate(checkIn.timestamp))")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        if !checkIn.message.isEmpty {
                            Text("\"\(checkIn.message)\"")
                                .font(.subheadline)
                                .italic()
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                    }
                }

                Spacer()

                VStack(spacing: 16) {
                    Button {
                        viewModel.showingMessageSheet = true
                    } label: {
                        Label("I Am Safe", systemImage: "checkmark.shield.fill")
                            .font(.title3.bold())
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.green)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }

                    if latestCheckIn != nil {
                        Button(role: .destructive) {
                            if let checkIn = latestCheckIn {
                                viewModel.clearCheckIn(checkIn, context: context)
                            }
                        } label: {
                            Label("Clear Status", systemImage: "xmark.circle")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.red.opacity(0.1))
                                .foregroundStyle(.red)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 32)
            }
            .navigationTitle("Emergency Check-In")
            .sheet(isPresented: $viewModel.showingMessageSheet) {
                MessageSheetView(viewModel: viewModel)
            }
        }
    }

    struct MessageSheetView: View {

        @Environment(\.modelContext) private var context
        @Environment(\.dismiss) private var dismiss
        @Bindable var viewModel: CheckInViewModel

        var body: some View {
            NavigationStack {
                Form {
                    Section {
                        TextField(
                            "Optional message (e.g. At home, all good)",
                            text: $viewModel.draftMessage,
                            axis: .vertical
                        )
                        .lineLimit(3...5)
                    } header: {
                        Text("Add a message")
                    } footer: {
                        Text("This will be saved with your check-in timestamp.")
                    }
                }
                .navigationTitle("I Am Safe")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { dismiss() }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Confirm") {
                            viewModel.checkIn(message: viewModel.draftMessage, context: context)
                        }
                    }
                }
            }
        }
    }
}
