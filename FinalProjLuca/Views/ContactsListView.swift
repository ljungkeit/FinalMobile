//
//  ContactsListView.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import SwiftUI
import SwiftData

struct ContactsListView: View {

    // SwiftData context from environment
    @Environment(\.modelContext) private var context

    // SwiftData query automatically stays in sync with the store
    @Query(sort: \Contact.name) private var contacts: [Contact]

    @State private var viewModel = ContactsViewModel()

    var body: some View {
        NavigationStack {
            List {
                ForEach(contacts) { contact in
                    ContactRowView(contact: contact)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            viewModel.startEditing(contact)
                        }
                }
                .onDelete { offsets in
                    viewModel.deleteContacts(at: offsets, from: contacts, context: context)
                }
            }
            .navigationTitle("Emergency Contacts")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        viewModel.startAddingContact()
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $viewModel.showingAddContact) {
                ContactFormView(viewModel: viewModel)
            }
            .overlay {
                // empty list message
                if contacts.isEmpty {
                    ContentUnavailableView(
                        "No Contacts Yet",
                        systemImage: "person.2.slash",
                        description: Text("Tap + to add your first emergency contact.")
                    )
                }
            }
        }
    }
    struct ContactFormView: View {

        @Environment(\.modelContext) private var context
        @Environment(\.dismiss) private var dismiss

        // Passed in from the list view
        @Bindable var viewModel: ContactsViewModel

        var body: some View {
            NavigationStack {
                Form {
                    Section("Basic Info") {
                        TextField("Full Name", text: $viewModel.draftName)
                        TextField("Phone Number", text: $viewModel.draftPhone)
                            .keyboardType(.phonePad)
                    }

                    Section("Details") {
                        TextField("Relationship (e.g. Mom, Roommate)", text: $viewModel.draftRelationship)
                        TextField("Notes", text: $viewModel.draftNotes, axis: .vertical)
                            .lineLimit(3...6)
                    }
                }
                .navigationTitle(viewModel.contactToEdit == nil ? "Add Contact" : "Edit Contact")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            dismiss()
                        }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save") {
                            viewModel.saveContact(context: context)
                        }
                        .disabled(!viewModel.canSave)
                    }
                }
            }
        }
    }
    struct ContactRowView: View {
        let contact: Contact

        var body: some View {
            VStack(alignment: .leading, spacing: 4) {
                Text(contact.name)
                    .font(.headline)
                HStack {
                    Text(contact.relationship)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(contact.phone)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.vertical, 4)
        }
    }
}
