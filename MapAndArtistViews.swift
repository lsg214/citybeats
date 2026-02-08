//
//  MapAndArtistViews.swift
//  Map View and Artist Detail - WITH EVENT PINS
//

import SwiftUI
import MapKit

// MARK: - Map View
struct MapView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var dataManager: DataManager
    @EnvironmentObject var locationManager: LocationManager
    @State private var selectedEvent: MusicEvent?
    @State private var searchText = ""
    @State private var showGenreFilter = false
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 30.2672, longitude: -97.7431),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    var body: some View {
        ZStack {
            Map(coordinateRegion: $region, annotationItems: dataManager.events) { event in
                MapAnnotation(coordinate: event.location.coordinate.clCoordinate) {
                    Button(action: {
                        withAnimation(.spring()) {
                            selectedEvent = event
                        }
                    }) {
                        EventMapPin(event: event, isSelected: selectedEvent?.id == event.id)
                    }
                }
            }
            .overlay(themeManager.currentTheme.backgroundColor.opacity(0.05))
            .ignoresSafeArea()
            
            VStack {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Find events in Austin...", text: $searchText)
                    Button(action: { withAnimation { showGenreFilter.toggle() } }) {
                        Image(systemName: showGenreFilter ? "xmark" : "line.3.horizontal.decrease")
                            .foregroundColor(themeManager.currentTheme.accentColor)
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white)
                        .shadow(radius: 5)
                )
                .padding()
                
                if showGenreFilter {
                    ScrollView {
                        VStack(spacing: 8) {
                            ForEach(MusicGenre.allCases, id: \.self) { genre in
                                Button(action: {
                                    themeManager.selectGenre(genre)
                                    withAnimation {
                                        showGenreFilter = false
                                    }
                                }) {
                                    HStack {
                                        Text(genre.rawValue)
                                            .font(.system(size: 16, weight: .medium))
                                            .foregroundColor(.black)
                                        Spacer()
                                        if themeManager.selectedGenre == genre {
                                            Image(systemName: "checkmark")
                                                .foregroundColor(themeManager.currentTheme.accentColor)
                                        }
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(8)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    .frame(maxHeight: 300)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white)
                            .shadow(radius: 10)
                    )
                    .padding(.horizontal)
                    .transition(.move(edge: .top).combined(with: .opacity))
                }
                
                Spacer()
                
                if let event = selectedEvent {
                    EventDetailCard(event: event, onClose: {
                        withAnimation {
                            selectedEvent = nil
                        }
                    })
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
    }
}

// MARK: - Event Map Pin
struct EventMapPin: View {
    let event: MusicEvent
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(isSelected ? Color(hex: "E87461") : Color(hex: "F4A261"))
                    .frame(width: isSelected ? 50 : 40, height: isSelected ? 50 : 40)
                    .shadow(color: Color.black.opacity(0.3), radius: 4, y: 2)
                
                if isSelected {
                    Circle()
                        .stroke(Color(hex: "E87461").opacity(0.3), lineWidth: 8)
                        .frame(width: 60, height: 60)
                        .scaleEffect(1.2)
                }
                
                Image(systemName: "music.note")
                    .font(.system(size: isSelected ? 22 : 18, weight: .bold))
                    .foregroundColor(.white)
            }
            
            Path { path in
                path.move(to: CGPoint(x: isSelected ? 25 : 20, y: isSelected ? 50 : 40))
                path.addLine(to: CGPoint(x: isSelected ? 20 : 15, y: isSelected ? 60 : 50))
                path.addLine(to: CGPoint(x: isSelected ? 30 : 25, y: isSelected ? 60 : 50))
                path.closeSubpath()
            }
            .fill(isSelected ? Color(hex: "E87461") : Color(hex: "F4A261"))
        }
    }
}

// MARK: - Event Detail Card
struct EventDetailCard: View {
    let event: MusicEvent
    let onClose: () -> Void
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 16) {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "E87461"), Color(hex: "F4A261")],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 70, height: 70)
                    .overlay(
                        Image(systemName: "music.mic")
                            .font(.system(size: 30))
                            .foregroundColor(.white)
                    )
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(event.title)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.black)
                    
                    Text(event.artist.stageName)
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(themeManager.currentTheme.accentColor)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "calendar")
                            .font(.system(size: 12))
                        Text(event.date.formatted(date: .abbreviated, time: .shortened))
                            .font(.system(size: 13))
                    }
                    .foregroundColor(.gray)
                }
                
                Spacer()
                
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.white)
            .clipShape(RoundedCorner(radius: 16, corners: [.topLeft, .topRight]))
            
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 4) {
                    Image(systemName: "mappin.circle.fill")
                        .font(.system(size: 14))
                        .foregroundColor(themeManager.currentTheme.accentColor)
                    Text(event.location.name)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.black)
                }
                .padding(.horizontal)
                
                Text(event.description)
                    .font(.system(size: 15))
                    .foregroundColor(Color(hex: "4A5859"))
                    .lineSpacing(4)
                    .padding(.horizontal)
                
                HStack(spacing: 10) {
                    ForEach(event.artist.genres.prefix(3), id: \.self) { genre in
                        Text("#\(genre)")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(themeManager.currentTheme.accentColor)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(themeManager.currentTheme.accentColor.opacity(0.1))
                            .cornerRadius(8)
                    }
                }
                .padding(.horizontal)
                
                HStack(spacing: 12) {
                    NavigationLink(destination: ArtistDetailView(artist: event.artist)) {
                        Text("View Artist")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(themeManager.currentTheme.accentColor)
                            .cornerRadius(12)
                    }
                    
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "calendar.badge.plus")
                            Text("Add to Calendar")
                        }
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(themeManager.currentTheme.accentColor)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(themeManager.currentTheme.accentColor, lineWidth: 2)
                        )
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
            .background(Color.white)
        }
        .background(Color.white)
        .cornerRadius(16)
        .shadow(radius: 20)
        .padding()
    }
}

// MARK: - Artist Detail View
struct ArtistDetailView: View {
    let artist: Artist
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var dataManager: DataManager
    @State private var showTipSheet = false
    @State private var showRequestSheet = false
    @State private var showShareSheet = false
    
    var isFavorite: Bool {
        dataManager.isFavorite(artist.id)
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                ZStack(alignment: .top) {
                    LinearGradient(
                        colors: themeManager.currentTheme.gradientColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .frame(height: 300)
                    
                    VStack(spacing: 0) {
                        HStack {
                            Button(action: { dismiss() }) {
                                Circle()
                                    .fill(Color.white.opacity(0.9))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Image(systemName: "chevron.left")
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundColor(.black)
                                    )
                            }
                            
                            Spacer()
                            
                            HStack(spacing: 16) {
                                Button(action: {
                                    dataManager.toggleFavorite(artist.id)
                                }) {
                                    Circle()
                                        .fill(Color.white.opacity(0.9))
                                        .frame(width: 40, height: 40)
                                        .overlay(
                                            Image(systemName: isFavorite ? "heart.fill" : "heart")
                                                .font(.system(size: 16, weight: .semibold))
                                                .foregroundColor(isFavorite ? .red : .black)
                                        )
                                }
                                
                                Button(action: {
                                    showShareSheet = true
                                }) {
                                    Circle()
                                        .fill(Color.white.opacity(0.9))
                                        .frame(width: 40, height: 40)
                                        .overlay(
                                            Image(systemName: "square.and.arrow.up")
                                                .font(.system(size: 16, weight: .semibold))
                                                .foregroundColor(.black)
                                        )
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 50)
                        
                        Spacer()
                        
                        Circle()
                            .fill(Color.white)
                            .frame(width: 140, height: 140)
                            .overlay(
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color(hex: "E87461"), Color(hex: "F4A261")],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .frame(width: 130, height: 130)
                                    .overlay(
                                        Image(systemName: "music.mic")
                                            .font(.system(size: 50))
                                            .foregroundColor(.white)
                                    )
                            )
                            .padding(.bottom, 20)
                    }
                    .frame(height: 300)
                }
                
                VStack(spacing: 0) {
                    VStack(spacing: 8) {
                        HStack(spacing: 8) {
                            Text(artist.stageName)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.black)
                            
                            if artist.isVerified {
                                Circle()
                                    .fill(Color.blue)
                                    .frame(width: 24, height: 24)
                                    .overlay(
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 12, weight: .bold))
                                            .foregroundColor(.white)
                                    )
                            }
                            
                            HStack(spacing: 4) {
                                Text("STREAMING")
                                    .font(.system(size: 10))
                                    .foregroundColor(.gray)
                                Toggle("", isOn: .constant(artist.isRecording))
                                    .labelsHidden()
                                    .scaleEffect(0.8)
                                    .tint(themeManager.currentTheme.accentColor)
                                    .disabled(true)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        
                        HStack(spacing: 40) {
                            StatColumn(value: String(format: "%.1fK", Double(artist.likes) / 1000), label: "LIKES")
                            StatColumn(value: String(format: "%.1fK", Double(artist.followers) / 1000), label: "FOLLOWERS")
                            StatColumn(value: String(format: "$%.1fK", artist.totalTips / 1000), label: "TIPS")
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                        
                        HStack(spacing: 12) {
                            Button(action: { showRequestSheet = true }) {
                                HStack(spacing: 8) {
                                    Image(systemName: "music.note")
                                        .font(.system(size: 16))
                                    Text("SONG REQUEST")
                                        .font(.system(size: 15, weight: .bold))
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(themeManager.currentTheme.accentColor)
                                .cornerRadius(14)
                            }
                            
                            Button(action: { showTipSheet = true }) {
                                HStack(spacing: 8) {
                                    Image(systemName: "banknote")
                                        .font(.system(size: 16))
                                    Text("TIP ARTIST")
                                        .font(.system(size: 15, weight: .bold))
                                }
                                .foregroundColor(themeManager.currentTheme.accentColor)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.white)
                                .cornerRadius(14)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(themeManager.currentTheme.accentColor, lineWidth: 2)
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.bottom, 20)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color.white)
                            .offset(y: -30)
                    )
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("GALLERY")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.black)
                            Spacer()
                            Button("SEE ALL") {}
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(themeManager.currentTheme.accentColor)
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 24)
                        
                        LazyVGrid(
                            columns: [
                                GridItem(.flexible(), spacing: 10),
                                GridItem(.flexible(), spacing: 10),
                                GridItem(.flexible(), spacing: 10)
                            ],
                            spacing: 10
                        ) {
                            ForEach(0..<6, id: \.self) { index in
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(
                                        LinearGradient(
                                            colors: [Color(hex: "4A5859"), Color(hex: "2D2D2D")],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .aspectRatio(1, contentMode: .fit)
                                    .overlay(
                                        Image(systemName: "play.circle.fill")
                                            .font(.system(size: 32))
                                            .foregroundColor(.white.opacity(0.9))
                                    )
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("About \(artist.stageName)")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.black)
                        
                        Text(artist.bio)
                            .font(.system(size: 15))
                            .foregroundColor(Color(hex: "4A5859"))
                            .lineSpacing(4)
                        
                        HStack(spacing: 10) {
                            ForEach(artist.genres, id: \.self) { genre in
                                Text("#\(genre)")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(themeManager.currentTheme.accentColor)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(themeManager.currentTheme.accentColor.opacity(0.1))
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)
                    .padding(.bottom, 40)
                }
                .background(themeManager.currentTheme.backgroundColor)
            }
        }
        .ignoresSafeArea(edges: .top)
        .background(themeManager.currentTheme.backgroundColor)
        .navigationBarHidden(true)
        .sheet(isPresented: $showTipSheet) {
            TipSheet(artist: artist)
        }
        .sheet(isPresented: $showRequestSheet) {
            SongRequestSheet(artist: artist)
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(artist: artist)
        }
    }
}

// MARK: - Share Sheet
struct ShareSheet: View {
    let artist: Artist
    @Environment(\.dismiss) var dismiss
    @State private var showCopiedAlert = false
    
    var shareLink: String {
        "https://citybeats.app/artist/\(artist.id)"
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                VStack(spacing: 12) {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color(hex: "E87461"), Color(hex: "F4A261")],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(width: 80, height: 80)
                        .overlay(
                            Image(systemName: "music.mic")
                                .font(.system(size: 35))
                                .foregroundColor(.white)
                        )
                    
                    Text("Share \(artist.stageName)")
                        .font(.system(size: 24, weight: .bold))
                    
                    Text("Share this artist with your friends!")
                        .font(.system(size: 15))
                        .foregroundColor(.gray)
                }
                .padding(.top, 20)
                
                VStack(spacing: 16) {
                    HStack {
                        Text(shareLink)
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .lineLimit(1)
                        
                        Spacer()
                        
                        Button(action: {
                            UIPasteboard.general.string = shareLink
                            showCopiedAlert = true
                        }) {
                            HStack(spacing: 6) {
                                Image(systemName: "doc.on.doc")
                                Text("Copy")
                            }
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(Color(hex: "E87461"))
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                    
                    Text("Share via")
                        .font(.system(size: 16, weight: .semibold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    HStack(spacing: 20) {
                        ShareButton(icon: "message.fill", title: "Messages", color: .green)
                        ShareButton(icon: "envelope.fill", title: "Email", color: .blue)
                        ShareButton(icon: "link", title: "Copy Link", color: Color(hex: "E87461")) {
                            UIPasteboard.general.string = shareLink
                            showCopiedAlert = true
                        }
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(Color(hex: "E87461"))
                }
            }
            .alert("Link Copied!", isPresented: $showCopiedAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("The link has been copied to your clipboard")
            }
        }
    }
}

struct ShareButton: View {
    let icon: String
    let title: String
    let color: Color
    var action: (() -> Void)?
    
    var body: some View {
        Button(action: { action?() }) {
            VStack(spacing: 8) {
                Circle()
                    .fill(color)
                    .frame(width: 60, height: 60)
                    .overlay(
                        Image(systemName: icon)
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                    )
                
                Text(title)
                    .font(.system(size: 12))
                    .foregroundColor(.black)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct StatColumn: View {
    let value: String
    let label: String
    
    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.black)
            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.gray)
        }
    }
}
