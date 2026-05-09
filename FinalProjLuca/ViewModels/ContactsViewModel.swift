//
//  ContactsViewModel.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//

import Foundation
import SwiftData

@Observable
class ContactsViewModel {


    // controls if showing add / edit
    var showingAddContact = false

    // if nil, new contact, if not nil, editing contact.
    var contactToEdit: Contact? = nil

    // form fields for add and edit
    var draftName = ""
    var draftPhone = ""
    var draftRelationship = ""
    var draftNotes = ""

    // user taps "Add Contact"
    func startAddingContact() {
        contactToEdit = nil
        clearDraft()
        showingAddContact = true
    }

    // user taps contact to edit
    func startEditing(_ contact: Contact) {
        contactToEdit = contact
        draftName = contact.name
        draftPhone = contact.phone
        draftRelationship = contact.relationship
        draftNotes = contact.notes
        showingAddContact = true
    }

    // Saves a new contact or makes edits
    func saveContact(context: ModelContext) {
        if let existing = contactToEdit {
            // Edit flow — update properties directly (SwiftData auto-saves)
            existing.name = draftName
            existing.phone = draftPhone
            existing.relationship = draftRelationship
            existing.notes = draftNotes
        } else {
            // Add flow — insert a new Contact into the store
            let newContact = Contact(
                name: draftName,
                phone: draftPhone,
                relationship: draftRelationship,
                notes: draftNotes
            )
            context.insert(newContact)
        }
        showingAddContact = false
        clearDraft()
    }

    // Deletes one or more contacts from an IndexSet
    func deleteContacts(at offsets: IndexSet, from contacts: [Contact], context: ModelContext) {
        for index in offsets {
            context.delete(contacts[index])
        }
    }

    // Returns true if the current draft has enough info to save
    var canSave: Bool {
        !draftName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !draftPhone.trimmingCharacters(in: .whitespaces).isEmpty
    }

    private func clearDraft() {
        draftName = ""
        draftPhone = ""
        draftRelationship = ""
        draftNotes = ""
    }
}
