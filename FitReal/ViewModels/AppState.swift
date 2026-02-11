import SwiftUI
import Combine

class AppState: ObservableObject {
    @Published var hasPostedToday = false
    @Published var todayFit: OutfitPost?
    @Published var friendsPosts: [OutfitPost] = []
    @Published var currentUser: User
    
    init() {
        // Mock current user
        self.currentUser = User(
            id: UUID(),
            username: "you",
            profileImage: nil
        )
        
        checkIfPostedToday()
        loadMockData()
    }
    
    func checkIfPostedToday() {
        // Check if user has posted within today's window
        if let fit = todayFit {
            let calendar = Calendar.current
            hasPostedToday = calendar.isDateInToday(fit.timestamp)
        }
    }
    
    func canPostNow() -> Bool {
        let calendar = Calendar.current
        let now = Date()
        
        // Get Eastern timezone
        guard let easternTimeZone = TimeZone(identifier: "America/New_York") else {
            return false
        }
        
        var easternCalendar = calendar
        easternCalendar.timeZone = easternTimeZone
        
        let components = easternCalendar.dateComponents([.hour], from: now)
        guard let hour = components.hour else { return false }
        
        // Can post between 8 AM and 10 PM Eastern
        return hour >= 8 && hour < 22 && !hasPostedToday
    }
    
    func getTimeWindowMessage() -> String {
        let calendar = Calendar.current
        let now = Date()
        
        guard let easternTimeZone = TimeZone(identifier: "America/New_York") else {
            return "Error determining time"
        }
        
        var easternCalendar = calendar
        easternCalendar.timeZone = easternTimeZone
        
        let components = easternCalendar.dateComponents([.hour], from: now)
        guard let hour = components.hour else { return "Error" }
        
        if hasPostedToday {
            return "You've already posted today! Come back tomorrow 🎉"
        }
        
        if hour < 8 {
            return "Posting opens at 8:00 AM ET"
        } else if hour >= 22 {
            return "Posting closed for today. Opens tomorrow at 8:00 AM ET"
        } else {
            let closeHour = 22 - hour
            let closeMin = 60 - calendar.component(.minute, from: now)
            if closeHour == 0 {
                return "Post your fit! Closes in \(closeMin) min"
            }
            return "Post your fit! Closes at 10:00 PM ET"
        }
    }
    
    func postOutfit(image: UIImage) {
        let newPost = OutfitPost(
            id: UUID(),
            user: currentUser,
            image: image,
            timestamp: Date()
        )
        
        todayFit = newPost
        hasPostedToday = true
    }
    
    private func loadMockData() {
        // Mock friend data
        let mockUsers = [
            User(id: UUID(), username: "sarah_style", profileImage: nil),
            User(id: UUID(), username: "mike_fits", profileImage: nil),
            User(id: UUID(), username: "emma.ootd", profileImage: nil),
            User(id: UUID(), username: "alex_fashion", profileImage: nil)
        ]
        
        // Create some mock posts from earlier today
        let calendar = Calendar.current
        friendsPosts = mockUsers.enumerated().map { index, user in
            let hoursAgo = Double(index + 1)
            let timestamp = calendar.date(byAdding: .hour, value: -Int(hoursAgo), to: Date()) ?? Date()
            
            return OutfitPost(
                id: UUID(),
                user: user,
                image: nil, // In real app, would have actual images
                timestamp: timestamp
            )
        }
    }
}
