//
//  ModelsAndTheme.swift
//  Data Models and Theme System
//

import SwiftUI
import CoreLocation
import Combine

// MARK: - Artist Model
struct Artist: Identifiable, Codable {
    let id: String
    var stageName: String
    var legalName: String?
    var bio: String
    var genres: [String]
    var profileImageURL: String?
    var isVerified: Bool
    var apppPermitID: String?
    var rating: Double
    var followers: Int
    var likes: Int
    var totalTips: Double
    var isLive: Bool
    var isRecording: Bool
    var currentLocation: Location?
    var previewVideos: [VideoPreview]
    var phoneNumber: String?
    
    init(id: String = UUID().uuidString,
         stageName: String,
         legalName: String? = nil,
         bio: String = "",
         genres: [String] = [],
         profileImageURL: String? = nil,
         isVerified: Bool = false,
         apppPermitID: String? = nil,
         rating: Double = 0.0,
         followers: Int = 0,
         likes: Int = 0,
         totalTips: Double = 0.0,
         isLive: Bool = false,
         isRecording: Bool = false,
         currentLocation: Location? = nil,
         previewVideos: [VideoPreview] = [],
         phoneNumber: String? = nil) {
        self.id = id
        self.stageName = stageName
        self.legalName = legalName
        self.bio = bio
        self.genres = genres
        self.profileImageURL = profileImageURL
        self.isVerified = isVerified
        self.apppPermitID = apppPermitID
        self.rating = rating
        self.followers = followers
        self.likes = likes
        self.totalTips = totalTips
        self.isLive = isLive
        self.isRecording = isRecording
        self.currentLocation = currentLocation
        self.previewVideos = previewVideos
        self.phoneNumber = phoneNumber
    }
}

// MARK: - Location Model
struct Location: Codable, Equatable {
    let name: String
    let address: String
    let coordinate: Coordinate
    
    struct Coordinate: Codable, Equatable {
        let latitude: Double
        let longitude: Double
        
        var clCoordinate: CLLocationCoordinate2D {
            CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        }
    }
}

// MARK: - Music Event Model
struct MusicEvent: Identifiable {
    let id: String
    let title: String
    let artist: Artist
    let date: Date
    let location: Location
    let description: String
}

// MARK: - Video Preview
struct VideoPreview: Identifiable, Codable {
    let id: String
    let thumbnailURL: String
    let videoURL: String
    let title: String
    let duration: Int
    
    init(id: String = UUID().uuidString,
         thumbnailURL: String,
         videoURL: String,
         title: String,
         duration: Int) {
        self.id = id
        self.thumbnailURL = thumbnailURL
        self.videoURL = videoURL
        self.title = title
        self.duration = duration
    }
}

// MARK: - Venue
struct Venue: Identifiable, Codable {
    let id: String
    let name: String
    let address: String
    let location: Location
    let capacity: Int
    let genres: [String]
    let description: String
    
    init(id: String = UUID().uuidString,
         name: String,
         address: String,
         location: Location,
         capacity: Int,
         genres: [String] = [],
         description: String = "") {
        self.id = id
        self.name = name
        self.address = address
        self.location = location
        self.capacity = capacity
        self.genres = genres
        self.description = description
    }
}

// MARK: - Music Genre Themes
enum MusicGenre: String, CaseIterable {
    case all = "All"
    case punk = "Punk"
    case kpop = "K-Pop"
    case classical = "Classical"
    case oldies = "Oldies"
    case jazz = "Jazz"
    case country = "Country"
    case rock = "Rock"
    case electronic = "Electronic"
    case indiefolk = "Indie Folk"
    case soul = "Soul"
    
    var icon: String {
        switch self {
        case .all: return "music.note"
        case .punk: return "flame.fill"
        case .kpop: return "star.fill"
        case .classical: return "music.quarternote.3"
        case .oldies: return "vinyl.fill"
        case .jazz: return "music.note.list"
        case .country: return "guitars"
        case .rock: return "guitars.fill"
        case .electronic: return "waveform"
        case .indiefolk: return "leaf.fill"
        case .soul: return "heart.fill"
        }
    }
    
    var theme: GenreTheme {
        switch self {
        case .all:
            return GenreTheme(
                primaryColor: Color(hex: "E87461"),
                secondaryColor: Color(hex: "F4A261"),
                accentColor: Color(hex: "E76F51"),
                backgroundColor: Color(hex: "FAF3E0"),
                textColor: Color(hex: "2D2D2D"),
                gradientColors: [Color(hex: "E87461"), Color(hex: "F4A261")]
            )
        case .punk:
            return GenreTheme(
                primaryColor: Color(hex: "FF006E"),
                secondaryColor: Color(hex: "00F5FF"),
                accentColor: Color(hex: "FFBE0B"),
                backgroundColor: Color(hex: "0A0A0A"),
                textColor: Color(hex: "FFFFFF"),
                gradientColors: [Color(hex: "FF006E"), Color(hex: "8338EC"), Color(hex: "00F5FF")]
            )
        case .kpop:
            return GenreTheme(
                primaryColor: Color(hex: "FF69B4"),
                secondaryColor: Color(hex: "DA70D6"),
                accentColor: Color(hex: "FF1493"),
                backgroundColor: Color(hex: "FFF0F5"),
                textColor: Color(hex: "4A0E4E"),
                gradientColors: [Color(hex: "FF69B4"), Color(hex: "DA70D6"), Color(hex: "FFB6C1")]
            )
        case .classical:
            return GenreTheme(
                primaryColor: Color(hex: "C9A96E"),
                secondaryColor: Color(hex: "8B7355"),
                accentColor: Color(hex: "D4AF37"),
                backgroundColor: Color(hex: "F5F5DC"),
                textColor: Color(hex: "3E2723"),
                gradientColors: [Color(hex: "D4AF37"), Color(hex: "C9A96E")]
            )
        case .oldies:
            return GenreTheme(
                primaryColor: Color(hex: "E8B86D"),
                secondaryColor: Color(hex: "8B4513"),
                accentColor: Color(hex: "FF6B35"),
                backgroundColor: Color(hex: "FAEBD7"),
                textColor: Color(hex: "4A3728"),
                gradientColors: [Color(hex: "E8B86D"), Color(hex: "FF6B35")]
            )
        case .jazz:
            return GenreTheme(
                primaryColor: Color(hex: "2C3E50"),
                secondaryColor: Color(hex: "E67E22"),
                accentColor: Color(hex: "F39C12"),
                backgroundColor: Color(hex: "1A1A2E"),
                textColor: Color(hex: "ECF0F1"),
                gradientColors: [Color(hex: "2C3E50"), Color(hex: "E67E22")]
            )
        case .country:
            return GenreTheme(
                primaryColor: Color(hex: "8B4513"),
                secondaryColor: Color(hex: "DEB887"),
                accentColor: Color(hex: "D2691E"),
                backgroundColor: Color(hex: "F5DEB3"),
                textColor: Color(hex: "3E2723"),
                gradientColors: [Color(hex: "8B4513"), Color(hex: "DEB887")]
            )
        case .rock:
            return GenreTheme(
                primaryColor: Color(hex: "FF0000"),
                secondaryColor: Color(hex: "1C1C1C"),
                accentColor: Color(hex: "FF4500"),
                backgroundColor: Color(hex: "2D2D2D"),
                textColor: Color(hex: "FFFFFF"),
                gradientColors: [Color(hex: "FF0000"), Color(hex: "8B0000")]
            )
        case .electronic:
            return GenreTheme(
                primaryColor: Color(hex: "00FFFF"),
                secondaryColor: Color(hex: "FF00FF"),
                accentColor: Color(hex: "00FF00"),
                backgroundColor: Color(hex: "0D0D0D"),
                textColor: Color(hex: "FFFFFF"),
                gradientColors: [Color(hex: "00FFFF"), Color(hex: "FF00FF"), Color(hex: "00FF00")]
            )
        case .indiefolk:
            return GenreTheme(
                primaryColor: Color(hex: "556B2F"),
                secondaryColor: Color(hex: "DEB887"),
                accentColor: Color(hex: "CD853F"),
                backgroundColor: Color(hex: "F0E68C"),
                textColor: Color(hex: "2F4F4F"),
                gradientColors: [Color(hex: "556B2F"), Color(hex: "DEB887")]
            )
        case .soul:
            return GenreTheme(
                primaryColor: Color(hex: "4B0082"),
                secondaryColor: Color(hex: "FF6347"),
                accentColor: Color(hex: "FFD700"),
                backgroundColor: Color(hex: "1C0A27"),
                textColor: Color(hex: "F5F5F5"),
                gradientColors: [Color(hex: "4B0082"), Color(hex: "FF6347")]
            )
        }
    }
}

struct GenreTheme {
    let primaryColor: Color
    let secondaryColor: Color
    let accentColor: Color
    let backgroundColor: Color
    let textColor: Color
    let gradientColors: [Color]
}

class ThemeManager: ObservableObject {
    @Published var selectedGenre: MusicGenre = .all
    
    var currentTheme: GenreTheme {
        selectedGenre.theme
    }
    
    func selectGenre(_ genre: MusicGenre) {
        withAnimation(.easeInOut(duration: 0.3)) {
            selectedGenre = genre
        }
    }
}

// MARK: - Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
