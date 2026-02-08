//
//  AllViews.swift
//  Login, SignUp, Discover - UPDATED VERSION
//

import SwiftUI
import MapKit

// MARK: - Login View
struct LoginView: View {
    @EnvironmentObject var authManager: AuthManager
    @State private var email = ""
    @State private var password = ""
    @State private var showSignUp = false
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "E87461"), Color(hex: "F4A261")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                VStack(spacing: 8) {
                    Text("CITYBEATS")
                        .font(.system(size: 48, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                        .tracking(2)
                    
                    Text("Austin, Texas")
                        .font(.custom("Snell Roundhand", size: 28))
                        .foregroundColor(.white.opacity(0.9))
                    
                    SkylineView()
                        .frame(height: 180)
                        .padding(.top, 20)
                }
                
                Spacer()
                
                VStack(spacing: 20) {
                    Text("Welcome back to the Live Music Capital")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(Color(hex: "6B5B4F"))
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 20)
                    
                    HStack {
                        Image(systemName: "envelope")
                            .foregroundColor(.gray)
                        TextField("Email", text: $email)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    
                    HStack {
                        Image(systemName: "lock")
                            .foregroundColor(.gray)
                        SecureField("Password", text: $password)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    
                    Button(action: {
                        authManager.signIn(email: email, password: password)
                    }) {
                        Text("Sign In")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(hex: "E87461"))
                            .cornerRadius(15)
                    }
                    
                    HStack {
                        Button("Forgot Password?") {}
                            .foregroundColor(.gray)
                        Spacer()
                        Button("Sign Up") { showSignUp = true }
                            .foregroundColor(Color(hex: "E87461"))
                            .fontWeight(.bold)
                    }
                    
                    Text("OR CONNECT WITH")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                        .padding(.top, 20)
                    
                    HStack(spacing: 30) {
                        Button(action: { authManager.signInWithApple() }) {
                            Image(systemName: "apple.logo")
                                .font(.system(size: 30))
                                .foregroundColor(.black)
                        }
                        Button(action: { authManager.signInWithGoogle() }) {
                            Image(systemName: "g.circle.fill")
                                .font(.system(size: 30))
                                .foregroundColor(Color(hex: "E87461"))
                        }
                    }
                }
                .padding(30)
                .background(Color(hex: "FAF3E0"))
                .clipShape(RoundedCorner(radius: 30, corners: [.topLeft, .topRight]))
            }
        }
        .sheet(isPresented: $showSignUp) {
            SignUpView()
        }
    }
}

// MARK: - Sign Up View
struct SignUpView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authManager: AuthManager
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var isArtist = false
    @State private var showVerification = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "FAF3E0").ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 8) {
                            Image(systemName: "music.note")
                                .font(.system(size: 60))
                                .foregroundColor(Color(hex: "E87461"))
                            Text("CityBeats")
                                .font(.system(size: 32, weight: .bold, design: .rounded))
                            Text("Discover the rhythm of the streets")
                                .font(.system(size: 14))
                                .italic()
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 40)
                        
                        FormField(icon: "person", placeholder: "First Name", text: $firstName)
                        FormField(icon: "person.fill", placeholder: "Last Name", text: $lastName)
                        FormField(icon: "envelope", placeholder: "Email", text: $email)
                        FormField(icon: "lock", placeholder: "Password", text: $password, isSecure: true)
                        FormField(icon: "lock.fill", placeholder: "Confirm Password", text: $confirmPassword, isSecure: true)
                        
                        Toggle("I'm an artist/performer", isOn: $isArtist)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(15)
                        
                        Button(action: {
                            let fullName = "\(firstName) \(lastName)"
                            authManager.signUp(email: email, password: password, isArtist: isArtist, name: fullName)
                            if isArtist {
                                showVerification = true
                            } else {
                                dismiss()
                            }
                        }) {
                            Text("Sign Up")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(hex: "E87461"))
                                .cornerRadius(15)
                        }
                    }
                    .padding(30)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(Color(hex: "E87461"))
                    }
                }
            }
            .fullScreenCover(isPresented: $showVerification) {
                ArtistVerificationView(onComplete: {
                    dismiss()
                })
            }
        }
    }
}

// MARK: - Form Field
struct FormField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.gray)
            if isSecure {
                SecureField(placeholder, text: $text)
            } else {
                TextField(placeholder, text: $text)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
    }
}

// MARK: - Skyline View
struct SkylineView: View {
    var body: some View {
        GeometryReader { geo in
            HStack(alignment: .bottom, spacing: 12) {
                Rectangle()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: 50, height: geo.size.height * 0.6)
                Rectangle()
                    .fill(Color.white.opacity(0.4))
                    .frame(width: 60, height: geo.size.height * 0.8)
                VStack(spacing: 0) {
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: 30))
                        path.addLine(to: CGPoint(x: 35, y: 0))
                        path.addLine(to: CGPoint(x: 70, y: 30))
                    }
                    .fill(Color.white.opacity(0.5))
                    Rectangle()
                        .fill(Color.white.opacity(0.5))
                        .frame(height: geo.size.height * 0.7)
                }
                .frame(width: 70, height: geo.size.height)
                Rectangle()
                    .fill(Color.white.opacity(0.35))
                    .frame(width: 55, height: geo.size.height * 0.65)
                Rectangle()
                    .fill(Color.white.opacity(0.45))
                    .frame(width: 45, height: geo.size.height * 0.55)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

// MARK: - Discover View
struct DiscoverView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var dataManager: DataManager
    @EnvironmentObject var authManager: AuthManager
    @State private var searchText = ""
    
    var liveArtists: [Artist] {
        dataManager.getLiveArtists()
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                themeManager.currentTheme.backgroundColor.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    HStack {
                        Text("CITYBEATS")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(themeManager.currentTheme.textColor)
                        Spacer()
                        
                        NavigationLink(destination: ProfileView()) {
                            Circle()
                                .fill(themeManager.currentTheme.accentColor)
                                .frame(width: 36, height: 36)
                                .overlay(
                                    Text(authManager.currentUser?.initials ?? "ML")
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundColor(.white)
                                )
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 20) {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                TextField("Find performers or venues...", text: $searchText)
                            }
                            .padding()
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(12)
                            .padding(.horizontal, 20)
                            
                            GenreFilterView()
                            
                            VibeCardsSection()
                            
                            if !liveArtists.isEmpty {
                                RecommendedSection(artists: Array(liveArtists.prefix(2)))
                            }
                            
                            Spacer(minLength: 100)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Genre Filter View
struct GenreFilterView: View {
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(MusicGenre.allCases, id: \.self) { genre in
                    GenreFilterChip(genre: genre)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct GenreFilterChip: View {
    let genre: MusicGenre
    @EnvironmentObject var themeManager: ThemeManager
    
    var isSelected: Bool {
        themeManager.selectedGenre == genre
    }
    
    var body: some View {
        Button(action: {
            themeManager.selectGenre(genre)
        }) {
            HStack(spacing: 6) {
                Image(systemName: genre.icon)
                    .font(.system(size: 12))
                Text(genre.rawValue)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : themeManager.currentTheme.textColor)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(isSelected ? themeManager.currentTheme.accentColor : Color.white)
            .cornerRadius(20)
        }
    }
}

// MARK: - Vibe Cards Section
struct VibeCardsSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Find Your Vibe")
                .font(.system(size: 20, weight: .bold))
                .padding(.horizontal, 20)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    VibeCard(title: "K-Pop", subtitle: "Feel the energy", emoji: "🎤", color: Color(hex: "FF69B4"))
                    VibeCard(title: "Classical", subtitle: "Timeless beauty", emoji: "🎻", color: Color(hex: "D4AF37"))
                    VibeCard(title: "Jazz", subtitle: "Smooth vibes", emoji: "🎷", color: Color(hex: "F39C12"))
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

struct VibeCard: View {
    let title: String
    let subtitle: String
    let emoji: String
    let color: Color
    @EnvironmentObject var themeManager: ThemeManager
    
    var genreForTitle: MusicGenre {
        switch title {
        case "K-Pop": return .kpop
        case "Classical": return .classical
        case "Jazz": return .jazz
        default: return .all
        }
    }
    
    var body: some View {
        Button(action: {
            themeManager.selectGenre(genreForTitle)
        }) {
            VStack(alignment: .leading, spacing: 8) {
                Text(emoji)
                    .font(.system(size: 32))
                Spacer()
                Text(title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding(16)
            .frame(width: 140, height: 140)
            .background(RoundedRectangle(cornerRadius: 16).fill(color))
        }
    }
}

// MARK: - Recommended Section
struct RecommendedSection: View {
    let artists: [Artist]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Live Now")
                .font(.system(size: 20, weight: .bold))
                .padding(.horizontal, 20)
            
            ForEach(artists) { artist in
                NavigationLink(destination: ArtistDetailView(artist: artist)) {
                    ArtistCard(artist: artist)
                }
            }
        }
    }
}

struct ArtistCard: View {
    let artist: Artist
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        HStack(spacing: 16) {
            Circle()
                .fill(themeManager.currentTheme.accentColor)
                .frame(width: 60, height: 60)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(artist.stageName)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.black)
                Text(artist.genres.first ?? "Music")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                if artist.isLive {
                    HStack(spacing: 4) {
                        Circle().fill(Color.red).frame(width: 8, height: 8)
                        Text("LIVE NOW")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.red)
                    }
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .padding(.horizontal, 20)
    }
}
