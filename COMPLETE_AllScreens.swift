//
//  COMPLETE_AllScreens.swift
//  ALL SCREENS - UPDATED WITH CLOSE BUTTONS AND FAVORITES
//

import SwiftUI
import MapKit

// MARK: - Saved Artists Screen (Image 7 - MY FAVORITE BEATS)
struct SavedArtistsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var dataManager: DataManager
    
    var favoriteArtists: [Artist] {
        dataManager.getFavoriteArtists()
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "F9D5A7"), Color(hex: "F4A261")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header with back button
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                            .padding()
                    }
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                            .padding()
                    }
                }
                
                // Location badge
                HStack(spacing: 4) {
                    Image(systemName: "mappin.circle.fill")
                        .font(.system(size: 12))
                    Text("AUSTIN, TX")
                        .font(.system(size: 12, weight: .bold))
                }
                .foregroundColor(Color(hex: "E87461"))
                .padding(.horizontal, 16)
                .padding(.vertical, 6)
                .background(Color.white)
                .cornerRadius(20)
                
                // Title card with skyline
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.3))
                        .frame(height: 120)
                    
                    VStack(spacing: 8) {
                        Text("MY FAVORITE BEATS")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                        
                        // Stats row
                        HStack(spacing: 30) {
                            VStack {
                                Image(systemName: "music.note.list")
                                    .font(.system(size: 24))
                                Text("\(favoriteArtists.count)")
                                    .font(.system(size: 18, weight: .bold))
                                Text("ARTISTS")
                                    .font(.system(size: 10, weight: .medium))
                            }
                            VStack {
                                Image(systemName: "guitars")
                                    .font(.system(size: 24))
                                Text("12")
                                    .font(.system(size: 18, weight: .bold))
                                Text("GENRES")
                                    .font(.system(size: 10, weight: .medium))
                            }
                            VStack {
                                Image(systemName: "waveform")
                                    .font(.system(size: 24))
                                Text("48")
                                    .font(.system(size: 18, weight: .bold))
                                Text("HOURS")
                                    .font(.system(size: 10, weight: .medium))
                            }
                        }
                        .foregroundColor(.white)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 20)
                
                // Artist cards
                ScrollView {
                    if favoriteArtists.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "heart.slash")
                                .font(.system(size: 60))
                                .foregroundColor(.gray.opacity(0.5))
                            
                            Text("No Favorites Yet")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.gray)
                            
                            Text("Start favoriting artists to see them here!")
                                .font(.system(size: 16))
                                .foregroundColor(.gray.opacity(0.8))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(.top, 80)
                    } else {
                        VStack(spacing: 16) {
                            ForEach(favoriteArtists) { artist in
                                NavigationLink(destination: ArtistDetailView(artist: artist)) {
                                    FavoriteArtistCard(artist: artist)
                                }
                            }
                        }
                        .padding()
                        .padding(.bottom, 100)
                    }
                }
                .background(
                    Color(hex: "FAF3E0")
                        .cornerRadius(30, corners: [.topLeft, .topRight])
                )
            }
        }
        .navigationBarHidden(true)
    }
}

struct FavoriteArtistCard: View {
    let artist: Artist
    
    var body: some View {
        HStack(spacing: 16) {
            // Artist image
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color(hex: "E87461"), Color(hex: "F4A261")],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 70, height: 70)
                .overlay(
                    Image(systemName: "music.mic")
                        .font(.system(size: 30))
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 6) {
                Text(artist.stageName)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.black)
                
                Text(artist.genres.first ?? "Music")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                
                HStack(spacing: 4) {
                    Image(systemName: "person.2.fill")
                        .font(.system(size: 11))
                    Text("\(artist.followers) followers")
                        .font(.system(size: 13))
                }
                .foregroundColor(.gray)
            }
            
            Spacer()
            
            // Listen Now button
            VStack(spacing: 8) {
                Button(action: {}) {
                    HStack(spacing: 6) {
                        Image(systemName: "play.fill")
                            .font(.system(size: 10))
                        Text("LISTEN NOW")
                            .font(.system(size: 11, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color(hex: "E87461"))
                    .cornerRadius(12)
                }
                
                if artist.isLive {
                    HStack(spacing: 3) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 6, height: 6)
                        Text("LIVE")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundColor(.red)
                    }
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.08), radius: 8, y: 4)
    }
}

// MARK: - Performance History Screen (Image 1 - My Musical Diary)
struct PerformanceHistoryView: View {
    @Environment(\.dismiss) var dismiss
    
    let performances = [
        PerformanceLog(time: "Oct 15, 4:45 PM", title: "Jazz & Sunset Session", location: "with Nikolas", venue: "South Congress, Austin, TX", earnings: "$45"),
        PerformanceLog(time: "Oct 12, 6:22 PM", title: "South Congress Festival '24", location: "with 28k Others", venue: "UNIVERSE", earnings: "$67"),
        PerformanceLog(time: "Oct 8, 10:03 PM", title: "Local Artists Jam", location: "with StreetBeats", venue: "UNIVERSE", earnings: "$30")
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "F4A261"), Color(hex: "E87461")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                            .padding()
                    }
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .padding()
                    }
                }
                
                // Title section
                VStack(spacing: 12) {
                    HStack(spacing: 4) {
                        Image(systemName: "mappin.circle.fill")
                            .font(.system(size: 12))
                        Text("AUSTIN, TX")
                            .font(.system(size: 12, weight: .bold))
                    }
                    .foregroundColor(Color(hex: "E87461"))
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .background(Color.white)
                    .cornerRadius(20)
                    
                    Text("MY MUSICAL DIARY")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Track your street performances & earnings")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.9))
                }
                .padding(.vertical, 20)
                
                // Performance list
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(performances.indices, id: \.self) { index in
                            PerformanceCard(performance: performances[index])
                        }
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
                .background(
                    Color(hex: "FAF3E0")
                        .cornerRadius(30, corners: [.topLeft, .topRight])
                )
            }
        }
        .navigationBarHidden(true)
    }
}

struct PerformanceLog {
    let time: String
    let title: String
    let location: String
    let venue: String
    let earnings: String
}

struct PerformanceCard: View {
    let performance: PerformanceLog
    
    var body: some View {
        HStack(spacing: 16) {
            // Time indicator
            VStack(spacing: 4) {
                Circle()
                    .fill(Color(hex: "E87461"))
                    .frame(width: 12, height: 12)
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 2)
            }
            .frame(height: 80)
            
            // Performance details
            VStack(alignment: .leading, spacing: 8) {
                Text(performance.time)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                
                Text(performance.title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.black)
                
                HStack(spacing: 8) {
                    Label(performance.location, systemImage: "person.2.fill")
                    Label(performance.venue, systemImage: "mappin.circle.fill")
                }
                .font(.system(size: 12))
                .foregroundColor(.gray)
            }
            
            Spacer()
            
            // Earnings
            Text(performance.earnings)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(Color(hex: "E87461"))
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, y: 2)
    }
}

// MARK: - Tip History View
struct TipHistoryView: View {
    @Environment(\.dismiss) var dismiss
    
    let tips = [
        TipRecord(date: "Oct 20", amount: "$25", from: "Sarah M.", message: "Amazing voice!"),
        TipRecord(date: "Oct 18", amount: "$15", from: "John D.", message: "Great set!"),
        TipRecord(date: "Oct 15", amount: "$30", from: "Emma L.", message: "Love your music")
    ]
    
    var body: some View {
        ZStack {
            Color(hex: "FAF3E0").ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.black)
                    }
                    Spacer()
                    Text("Tip History")
                        .font(.system(size: 22, weight: .bold))
                    Spacer()
                    Color.clear.frame(width: 20)
                }
                .padding(.horizontal)
                .padding(.top, 50)
                
                // Summary card
                VStack(spacing: 12) {
                    Text("Total Tips")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    
                    Text("$70")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(Color(hex: "E87461"))
                    
                    Text("This Month")
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.white)
                .cornerRadius(16)
                .padding(.horizontal)
                
                // Tips list
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(tips.indices, id: \.self) { index in
                            TipCard(tip: tips[index])
                        }
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct TipRecord {
    let date: String
    let amount: String
    let from: String
    let message: String
}

struct TipCard: View {
    let tip: TipRecord
    
    var body: some View {
        HStack(spacing: 16) {
            Circle()
                .fill(Color(hex: "E87461").opacity(0.2))
                .frame(width: 50, height: 50)
                .overlay(
                    Image(systemName: "dollarsign.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(Color(hex: "E87461"))
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(tip.from)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.black)
                
                Text(tip.message)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                
                Text(tip.date)
                    .font(.system(size: 12))
                    .foregroundColor(.gray.opacity(0.8))
            }
            
            Spacer()
            
            Text(tip.amount)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(Color(hex: "E87461"))
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
    }
}

// MARK: - Settings View
struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authManager: AuthManager
    @State private var artistLiveAlerts = true
    @State private var nearbyEvents = true
    @State private var locationSharing = true
    
    var body: some View {
        ZStack {
            Color(hex: "FAF3E0").ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.black)
                        }
                        Spacer()
                        Text("Settings")
                            .font(.system(size: 22, weight: .bold))
                        Spacer()
                        Button(action: {}) {
                            Image(systemName: "questionmark.circle")
                                .font(.system(size: 20))
                                .foregroundColor(.black)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 50)
                    
                    // Austin skyline banner
                    ZStack {
                        LinearGradient(
                            colors: [Color(hex: "F4A261"), Color(hex: "E87461")],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .frame(height: 130)
                        .cornerRadius(20)
                        
                        VStack(spacing: 6) {
                            Text("CITYBEATS")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                            Text("AUSTIN, TX")
                                .font(.system(size: 13))
                                .foregroundColor(.white.opacity(0.9))
                        }
                    }
                    .padding(.horizontal)
                    
                    // Account Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("ACCOUNT")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.gray)
                            .padding(.horizontal)
                        
                        Button(action: {}) {
                            HStack(spacing: 16) {
                                Circle()
                                    .fill(Color(hex: "E87461"))
                                    .frame(width: 50, height: 50)
                                    .overlay(
                                        Text(authManager.currentUser?.initials ?? "ML")
                                            .font(.system(size: 18, weight: .bold))
                                            .foregroundColor(.white)
                                    )
                                
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(authManager.currentUser?.name ?? "Music Lover")
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundColor(.black)
                                    Text(authManager.currentUser?.email ?? "user@email.com")
                                        .font(.system(size: 14))
                                        .foregroundColor(.gray)
                                }
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(14)
                        }
                        .padding(.horizontal)
                        
                        Button(action: {}) {
                            SettingsRow(
                                icon: "pencil.circle.fill",
                                title: "Edit Bio",
                                color: Color(hex: "F4A261")
                            )
                        }
                    }
                    
                    // Notifications Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("NOTIFICATIONS")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.gray)
                            .padding(.horizontal)
                        
                        SettingsToggleRow(
                            icon: "bell.badge.fill",
                            title: "Artist Live Alerts",
                            subtitle: "When followed buskers start",
                            isOn: $artistLiveAlerts,
                            color: .red
                        )
                        
                        SettingsToggleRow(
                            icon: "megaphone.fill",
                            title: "Nearby Events",
                            subtitle: "Local gigs near in Austin",
                            isOn: $nearbyEvents,
                            color: Color(hex: "E87461")
                        )
                    }
                    
                    // Privacy Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("PRIVACY")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.gray)
                            .padding(.horizontal)
                        
                        SettingsToggleRow(
                            icon: "location.fill",
                            title: "Location Sharing",
                            subtitle: "Help us surface buskers",
                            isOn: $locationSharing,
                            color: .blue
                        )
                    }
                    
                    Spacer(minLength: 100)
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundColor(color)
                .frame(width: 40)
            
            Text(title)
                .font(.system(size: 17))
                .foregroundColor(.black)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
        .padding(.horizontal)
    }
}

struct SettingsToggleRow: View {
    let icon: String
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundColor(color)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.black)
                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(Color(hex: "E87461"))
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
        .padding(.horizontal)
    }
}
