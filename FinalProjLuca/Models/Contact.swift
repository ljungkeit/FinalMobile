import Foundation
import SwiftData

@Model
class Contact {
    var id: UUID
    var name: String
    var phone: String
    var relationship: String
    var notes: String

    init(
        id: UUID = UUID(),
        name: String = "",
        phone: String = "",
        relationship: String = "",
        notes: String = ""
    ) {
        self.id = id
        self.name = name
        self.phone = phone
        self.relationship = relationship
        self.notes = notes
    }
}
