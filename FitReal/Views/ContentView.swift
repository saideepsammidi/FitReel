import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingCamera = false
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            FeedView()
                .tabItem {
                    Label("Feed", systemImage: "house.fill")
                }
                .tag(0)
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(1)
        }
        .accentColor(.black)
        .overlay(alignment: .bottom) {
            if selectedTab == 0 {
                CameraButton(showingCamera: $showingCamera)
                    .padding(.bottom, 80)
            }
        }
        .sheet(isPresented: $showingCamera) {
            CameraView(isPresented: $showingCamera)
        }
    }
}

struct FeedView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 0) {
                    // Time window banner
                    TimeWindowBanner()
                        .padding(.horizontal)
                        .padding(.vertical, 12)
                    
                    // Your post section
                    if let yourFit = appState.todayFit {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Your Fit")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            FitPostCard(post: yourFit, isYourPost: true)
                        }
                        .padding(.bottom, 20)
                    }
                    
                    // Friends' posts
                    if !appState.friendsPosts.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Friends")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ForEach(appState.friendsPosts) { post in
                                FitPostCard(post: post, isYourPost: false)
                            }
                        }
                    } else {
                        VStack(spacing: 12) {
                            Image(systemName: "person.2.slash")
                                .font(.system(size: 50))
                                .foregroundColor(.gray)
                            Text("No friends have posted yet")
                                .font(.headline)
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 60)
                    }
                }
                .padding(.top)
            }
            .navigationTitle("FitReal")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct TimeWindowBanner: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        HStack {
            Image(systemName: appState.hasPostedToday ? "checkmark.circle.fill" : "clock.fill")
                .foregroundColor(appState.canPostNow() ? .green : .orange)
            
            Text(appState.getTimeWindowMessage())
                .font(.subheadline)
                .fontWeight(.medium)
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(appState.canPostNow() ? Color.green.opacity(0.1) : Color.orange.opacity(0.1))
        )
    }
}

struct CameraButton: View {
    @EnvironmentObject var appState: AppState
    @Binding var showingCamera: Bool
    
    var body: some View {
        Button(action: {
            if appState.canPostNow() {
                showingCamera = true
            }
        }) {
            ZStack {
                Circle()
                    .fill(appState.canPostNow() ? Color.black : Color.gray)
                    .frame(width: 70, height: 70)
                    .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                
                Image(systemName: "camera.fill")
                    .font(.system(size: 28))
                    .foregroundColor(.white)
            }
        }
        .disabled(!appState.canPostNow())
    }
}

struct FitPostCard: View {
    let post: OutfitPost
    let isYourPost: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // User header
            HStack {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 36, height: 36)
                    .overlay(
                        Text(String(post.user.username.prefix(1)).uppercased())
                            .font(.headline)
                            .foregroundColor(.white)
                    )
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(post.user.username)
                        .font(.headline)
                    
                    Text(post.timeAgo)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            .padding(.horizontal)
            
            // Image placeholder or actual image
            if let image = post.uiImage {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(3/4, contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .clipped()
            } else {
                Rectangle()
                    .fill(LinearGradient(
                        colors: [Color.gray.opacity(0.2), Color.gray.opacity(0.4)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .aspectRatio(3/4, contentMode: .fill)
                    .overlay(
                        VStack {
                            Image(systemName: "tshirt.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.white.opacity(0.7))
                            Text("Today's Fit")
                                .font(.headline)
                                .foregroundColor(.white.opacity(0.7))
                        }
                    )
            }
            
            Divider()
                .padding(.top, 8)
        }
    }
}

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Profile header
                    VStack(spacing: 12) {
                        Circle()
                            .fill(Color.black)
                            .frame(width: 100, height: 100)
                            .overlay(
                                Text(String(appState.currentUser.username.prefix(1)).uppercased())
                                    .font(.system(size: 40, weight: .bold))
                                    .foregroundColor(.white)
                            )
                        
                        Text("@\(appState.currentUser.username)")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    .padding(.top, 20)
                    
                    // Stats
                    HStack(spacing: 40) {
                        VStack {
                            Text("7")
                                .font(.title)
                                .fontWeight(.bold)
                            Text("Fits Posted")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        VStack {
                            Text("42")
                                .font(.title)
                                .fontWeight(.bold)
                            Text("Friends")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        VStack {
                            Text("5")
                                .font(.title)
                                .fontWeight(.bold)
                            Text("Day Streak")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.gray.opacity(0.1))
                    )
                    .padding(.horizontal)
                    
                    Divider()
                        .padding(.vertical)
                    
                    // Past fits grid
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Fits")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 2) {
                            ForEach(0..<9) { index in
                                Rectangle()
                                    .fill(Color.gray.opacity(0.2))
                                    .aspectRatio(3/4, contentMode: .fill)
                                    .overlay(
                                        Image(systemName: "tshirt.fill")
                                            .foregroundColor(.gray.opacity(0.5))
                                    )
                            }
                        }
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
