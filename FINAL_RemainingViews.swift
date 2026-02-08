//
//  RemainingViews.swift
//  Profile, Messages, Verification, Sheets - NO DUPLICATES
//

import SwiftUI

// MARK: - Profile View
struct ProfileView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var authManager: AuthManager
    @State private var showVerification = false
    @State private var showSavedArtists = false
    @State private var showPerformanceHistory = false
    @State private var showTipHistory = false
    @State private var showSettings = false
    @State private var showRegisterVenue = false
    @State private var showDeactivateConfirmation = false
    @State private var showDeleteConfirmation = false
    
    var body: some View {
        NavigationView {
            ZStack {
                themeManager.currentTheme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        Circle()
                            .fill(themeManager.currentTheme.accentColor)
                            .frame(width: 100, height: 100)
                            .overlay(
                                Text(authManager.currentUser?.initials ?? "ML")
                                    .font(.system(size: 36, weight: .bold))
                                    .foregroundColor(.white)
                            )
                        
                        Text(authManager.currentUser?.name ?? "Music Lover")
                            .font(.system(size: 24, weight: .bold))
                        
                        Text(authManager.isArtist ? "🎸 Artist Account" : "🎵 Music Fan")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                        
                        if authManager.isArtist {
                            Button(action: { showVerification = true }) {
                                HStack {
                                    Image(systemName: "checkmark.seal.fill")
                                    Text("Apply for Verification")
                                }
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(themeManager.currentTheme.accentColor)
                                .cornerRadius(12)
                            }
                            .padding(.horizontal)
                        }
                        
                        VStack(spacing: 16) {
                            // USER-ONLY
                            if !authManager.isArtist {
                                Button(action: { showSavedArtists = true }) {
                                    ProfileMenuItem(icon: "heart.fill", title: "Saved Artists", color: .red)
                                }
                            }
                            
                            // ARTIST-ONLY
                            if authManager.isArtist {
                                Button(action: { showPerformanceHistory = true }) {
                                    ProfileMenuItem(icon: "clock.fill", title: "Performance History", color: .blue)
                                }
                                
                                Button(action: { showTipHistory = true }) {
                                    ProfileMenuItem(icon: "dollarsign.circle.fill", title: "Tip History", color: .green)
                                }
                                
                                Button(action: { showRegisterVenue = true }) {
                                    ProfileMenuItem(icon: "building.2.fill", title: "Register My Venue", color: .orange)
                                }
                            }
                            
                            // EVERYONE
                            Button(action: { showSettings = true }) {
                                ProfileMenuItem(icon: "gearshape.fill", title: "Settings", color: .gray)
                            }
                            
                            Divider()
                                .padding(.vertical, 10)
                            
                            Button(action: { authManager.signOut() }) {
                                HStack {
                                    Image(systemName: "rectangle.portrait.and.arrow.right")
                                        .foregroundColor(.orange)
                                        .frame(width: 30)
                                    Text("Sign Out")
                                        .foregroundColor(.black)
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                            }
                            
                            Button(action: { showDeactivateConfirmation = true }) {
                                HStack {
                                    Image(systemName: "pause.circle.fill")
                                        .foregroundColor(.orange)
                                        .frame(width: 30)
                                    Text("Deactivate Account")
                                        .foregroundColor(.orange)
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                            }
                            
                            Button(action: { showDeleteConfirmation = true }) {
                                HStack {
                                    Image(systemName: "trash.fill")
                                        .foregroundColor(.red)
                                        .frame(width: 30)
                                    Text("Delete Account")
                                        .foregroundColor(.red)
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                            }
                        }
                        .padding()
                        
                        Spacer(minLength: 100)
                    }
                    .padding(.top, 40)
                }
            }
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showVerification) {
            ArtistVerificationView(onComplete: {
                showVerification = false
            })
        }
        .fullScreenCover(isPresented: $showSavedArtists) {
            SavedArtistsView()
        }
        .fullScreenCover(isPresented: $showPerformanceHistory) {
            PerformanceHistoryView()
        }
        .fullScreenCover(isPresented: $showTipHistory) {
            TipHistoryView()
        }
        .fullScreenCover(isPresented: $showSettings) {
            SettingsView()
        }
        .fullScreenCover(isPresented: $showRegisterVenue) {
            RegisterVenueView()
        }
        .alert("Deactivate Account", isPresented: $showDeactivateConfirmation) {
            Button("Cancel", role: .cancel) {}
            Button("Deactivate", role: .destructive) {
                authManager.signOut()
            }
        } message: {
            Text("Your account will be temporarily deactivated. You can reactivate it anytime by signing back in.")
        }
        .alert("Delete Account Permanently", isPresented: $showDeleteConfirmation) {
            Button("Cancel", role: .cancel) {}
            Button("Delete Forever", role: .destructive) {
                authManager.signOut()
            }
        } message: {
            Text("⚠️ This action CANNOT be undone. All your data will be permanently deleted.")
        }
    }
}

struct ProfileMenuItem: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 30)
            Text(title)
                .foregroundColor(.black)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
    }
}

// MARK: - Messages View
struct MessagesView: View {
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        ZStack {
            themeManager.currentTheme.backgroundColor.ignoresSafeArea()
            
            VStack {
                Text("Messages")
                    .font(.system(size: 28, weight: .bold))
                    .padding()
                
                Spacer()
                
                VStack(spacing: 16) {
                    Image(systemName: "message.circle")
                        .font(.system(size: 80))
                        .foregroundColor(themeManager.currentTheme.accentColor)
                    Text("No messages yet")
                        .font(.system(size: 20, weight: .medium))
                    Text("Connect with artists and fans")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
        }
    }
}

// MARK: - Artist Verification View
struct ArtistVerificationView: View {
    @Environment(\.dismiss) var dismiss
    let onComplete: () -> Void
    @EnvironmentObject var themeManager: ThemeManager
    @State private var legalName = ""
    @State private var stageName = ""
    @State private var phoneNumber = ""
    @State private var permitID = ""
    @State private var showSkipConfirmation = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "FAF3E0").ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("STEP 1 OF 3")
                            .font(.system(size: 14, weight: .bold))
                        
                        HStack {
                            Spacer()
                            Text("Basic Information")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(themeManager.currentTheme.accentColor)
                        }
                        
                        ProgressBar(progress: 0.33, color: themeManager.currentTheme.accentColor)
                        
                        Text("Apply for APPP Status")
                            .font(.system(size: 28, weight: .bold))
                        
                        Text("Verification allows you to busk at authorized spots in Austin. Please enter your legal details.")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                        
                        VStack(alignment: .leading, spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Legal Name")
                                    .font(.system(size: 14, weight: .medium))
                                TextField("Enter your full legal name", text: $legalName)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Stage Name")
                                    .font(.system(size: 14, weight: .medium))
                                TextField("The name you perform under", text: $stageName)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Phone Number")
                                    .font(.system(size: 14, weight: .medium))
                                TextField("(512) 000-0000", text: $phoneNumber)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("APPP Permit ID")
                                        .font(.system(size: 14, weight: .medium))
                                    Spacer()
                                    Button("WHAT IS THIS?") {}
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundColor(themeManager.currentTheme.accentColor)
                                }
                                TextField("e.g. ATX-BUSK-2024", text: $permitID)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Verification Document")
                                    .font(.system(size: 14, weight: .medium))
                                
                                Button(action: {}) {
                                    VStack(spacing: 12) {
                                        Image(systemName: "arrow.up.doc.fill")
                                            .font(.system(size: 40))
                                            .foregroundColor(themeManager.currentTheme.accentColor)
                                        
                                        Text("Upload Permit or Government ID")
                                            .font(.system(size: 16, weight: .bold))
                                        
                                        Text("JPG, PNG, or PDF up to 10MB")
                                            .font(.system(size: 13))
                                            .foregroundColor(.gray)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(40)
                                    .background(themeManager.currentTheme.accentColor.opacity(0.2))
                                    .cornerRadius(16)
                                }
                            }
                        }
                        
                        Button(action: { onComplete() }) {
                            HStack {
                                Text("Next Step")
                                Image(systemName: "arrow.right")
                            }
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(themeManager.currentTheme.accentColor)
                            .cornerRadius(12)
                        }
                        
                        Text("By continuing, you agree to the Austin Street Performance Guidelines.")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                        
                        Button(action: { showSkipConfirmation = true }) {
                            Text("Skip for Now")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.gray)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        }
                    }
                    .padding()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { showSkipConfirmation = true }) {
                        Image(systemName: "arrow.left")
                            .foregroundColor(.black)
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text("Artist Verification")
                        .font(.system(size: 18, weight: .bold))
                }
            }
            .alert("Skip Verification?", isPresented: $showSkipConfirmation) {
                Button("Go Back", role: .cancel) {}
                Button("Yes, Skip", role: .destructive) {
                    onComplete()
                }
            } message: {
                Text("You won't be verified and cannot perform at official Austin locations. You can apply later in your profile.")
            }
        }
        .interactiveDismissDisabled()
    }
}

struct ProgressBar: View {
    let progress: Double
    let color: Color
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Rectangle()
                    .fill(color.opacity(0.2))
                    .frame(height: 8)
                    .cornerRadius(4)
                
                Rectangle()
                    .fill(color)
                    .frame(width: geometry.size.width * progress, height: 8)
                    .cornerRadius(4)
            }
        }
        .frame(height: 8)
    }
}

// MARK: - Tip Sheet
struct TipSheet: View {
    let artist: Artist
    @Environment(\.dismiss) var dismiss
    @State private var tipAmount = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("Support \(artist.stageName)")
                    .font(.system(size: 24, weight: .bold))
                
                TextField("Tip Amount", text: $tipAmount)
                    .keyboardType(.decimalPad)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                
                Button(action: { dismiss() }) {
                    Text("Send Tip")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(hex: "E87461"))
                        .cornerRadius(12)
                }
                
                Spacer()
            }
            .padding()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}

// MARK: - Song Request Sheet
struct SongRequestSheet: View {
    let artist: Artist
    @Environment(\.dismiss) var dismiss
    @State private var songRequest = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("Request a Song")
                    .font(.system(size: 24, weight: .bold))
                
                TextField("Song title or artist", text: $songRequest)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                
                Button(action: { dismiss() }) {
                    Text("Send Request")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(hex: "E87461"))
                        .cornerRadius(12)
                }
                
                Spacer()
            }
            .padding()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
