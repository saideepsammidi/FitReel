import SwiftUI

struct User: Identifiable, Codable {
    let id: UUID
    let username: String
    let profileImage: String?
}

struct OutfitPost: Identifiable, Codable {
    let id: UUID
    let user: User
    let image: Data?
    let timestamp: Date
    
    init(id: UUID, user: User, image: UIImage?, timestamp: Date) {
        self.id = id
        self.user = user
        self.image = image?.jpegData(compressionQuality: 0.8)
        self.timestamp = timestamp
    }
    
    var uiImage: UIImage? {
        guard let imageData = image else { return nil }
        return UIImage(data: imageData)
    }
    
    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}
