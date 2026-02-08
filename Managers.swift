//
//  Managers.swift
//  Austin Sounds - Location, Auth, and Data Managers
//

import Foundation
import CoreLocation
import Combine

// MARK: - Location Manager
class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let locationManager = CLLocationManager()
    @Published var userLocation: CLLocationCoordinate2D?
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
    
    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        requestLocationPermission()
    }
    
    func requestLocationPermission() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    func startUpdatingLocation() {
        locationManager.startUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        DispatchQueue.main.async {
            self.userLocation = location.coordinate
        }
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        DispatchQueue.main.async {
            self.authorizationStatus = manager.authorizationStatus
            if manager.authorizationStatus == .authorizedWhenInUse || 
               manager.authorizationStatus == .authorizedAlways {
                self.startUpdatingLocation()
            }
        }
    }
}

// MARK: - Auth Manager
class AuthManager: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    @Published var isArtist = false
    
    func signUp(email: String, password: String, isArtist: Bool, name: String = "Music Lover") {
        self.isArtist = isArtist
        signIn(email: email, password: password, name: name)
    }
    
    func signIn(email: String, password: String, name: String = "Music Lover") {
        // Simulate authentication
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isAuthenticated = true
            self.currentUser = User(
                id: UUID().uuidString,
                name: name,
                email: email
            )
        }
    }
    
    func signInWithApple() {
        signIn(email: "apple@user.com", password: "", name: "Apple User")
    }
    
    func signInWithGoogle() {
        signIn(email: "google@user.com", password: "", name: "Google User")
    }
    
    func signOut() {
        isAuthenticated = false
        currentUser = nil
    }
}

// MARK: - Data Manager
class DataManager: ObservableObject {
    @Published var artists: [Artist] = []
    @Published var venues: [Venue] = []
    @Published var favoriteArtistIDs: Set<String> = []
    @Published var events: [MusicEvent] = []
    
    init() {
        loadMockData()
    }
    
    func loadMockData() {
        // Create mock artists
        artists = [
            Artist(
                stageName: "Elias Moon",
                bio: "Acoustic Indie & Folk artist performing across Austin",
                genres: ["Indie", "Folk", "Acoustic"],
                isVerified: true,
                apppPermitID: "ATX-BUSK-2024",
                rating: 4.8,
                followers: 1250,
                likes: 12400,
                totalTips: 1800,
                isLive: true,
                isRecording: true,
                currentLocation: Location(
                    name: "6th Street Mall",
                    address: "6th St & Congress Ave",
                    coordinate: Location.Coordinate(latitude: 30.2672, longitude: -97.7431)
                )
            ),
            Artist(
                stageName: "Neon Soul",
                bio: "Hailing from the heart of Austin, Neon Soul blends soulful vocals with electronic beats.",
                genres: ["Soul", "Electronic"],
                isVerified: true,
                rating: 4.9,
                followers: 3200,
                likes: 12400,
                totalTips: 1800,
                isLive: true,
                isRecording: false,
                currentLocation: Location(
                    name: "6th Street, Austin",
                    address: "6th Street District",
                    coordinate: Location.Coordinate(latitude: 30.2676, longitude: -97.7428)
                )
            ),
            Artist(
                stageName: "River Moon",
                bio: "Indie folk singer-songwriter with haunting melodies",
                genres: ["Indie Folk"],
                isVerified: true,
                rating: 4.9,
                followers: 1200,
                likes: 8500,
                totalTips: 950,
                isLive: true,
                isRecording: false,
                currentLocation: Location(
                    name: "2nd St District",
                    address: "2nd Street",
                    coordinate: Location.Coordinate(latitude: 30.2650, longitude: -97.7450)
                )
            ),
            Artist(
                stageName: "Electric Echoes",
                bio: "Electronic indie artist bringing unique sounds to Austin streets",
                genres: ["Electronic", "Indie"],
                rating: 4.7,
                followers: 825,
                likes: 6200,
                totalTips: 720,
                isLive: false,
                currentLocation: Location(
                    name: "South Congress",
                    address: "South Congress Ave",
                    coordinate: Location.Coordinate(latitude: 30.2500, longitude: -97.7450)
                )
            ),
            Artist(
                stageName: "The Austin Grooves",
                bio: "Funky soul band bringing the groove to downtown",
                genres: ["Soul", "Funk"],
                isVerified: true,
                rating: 4.8,
                followers: 2100,
                likes: 15600,
                totalTips: 2400,
                isLive: true,
                currentLocation: Location(
                    name: "Rainey St District",
                    address: "Rainey Street",
                    coordinate: Location.Coordinate(latitude: 30.2606, longitude: -97.7383)
                )
            ),
            Artist(
                stageName: "Velvet Soul Trio",
                bio: "Smooth jazz and soul trio",
                genres: ["Jazz", "Soul"],
                rating: 4.6,
                followers: 612,
                likes: 4800,
                totalTips: 580,
                isLive: false,
                currentLocation: Location(
                    name: "West 6th",
                    address: "West 6th Street",
                    coordinate: Location.Coordinate(latitude: 30.2690, longitude: -97.7500)
                )
            )
        ]
        
        // Create mock venues
        venues = [
            Venue(
                name: "The Groovers Venue",
                address: "123 Music Lane",
                location: Location(
                    name: "Downtown",
                    address: "123 Music Lane",
                    coordinate: Location.Coordinate(latitude: 30.2700, longitude: -97.7400)
                ),
                capacity: 150,
                genres: ["Rock", "Jazz"],
                description: "Intimate venue for live performances"
            )
        ]
        
        // Create mock events
        events = [
            MusicEvent(
                id: "event1",
                title: "Sunset Jazz Session",
                artist: artists[0],
                date: Date().addingTimeInterval(3600),
                location: Location(
                    name: "6th Street Mall",
                    address: "6th St & Congress Ave",
                    coordinate: Location.Coordinate(latitude: 30.2672, longitude: -97.7431)
                ),
                description: "Join Elias Moon for an intimate acoustic set as the sun sets over downtown Austin."
            ),
            MusicEvent(
                id: "event2",
                title: "Electronic Soul Night",
                artist: artists[1],
                date: Date().addingTimeInterval(7200),
                location: Location(
                    name: "6th Street, Austin",
                    address: "6th Street District",
                    coordinate: Location.Coordinate(latitude: 30.2676, longitude: -97.7428)
                ),
                description: "Neon Soul brings electronic beats and soulful vibes to the heart of 6th Street."
            ),
            MusicEvent(
                id: "event3",
                title: "Indie Folk Evening",
                artist: artists[2],
                date: Date().addingTimeInterval(10800),
                location: Location(
                    name: "2nd St District",
                    address: "2nd Street",
                    coordinate: Location.Coordinate(latitude: 30.2650, longitude: -97.7450)
                ),
                description: "River Moon performs haunting melodies in the 2nd Street District."
            )
        ]
    }
    
    func getArtistsByGenre(_ genre: MusicGenre) -> [Artist] {
        if genre == .all {
            return artists
        }
        return artists.filter { artist in
            artist.genres.contains { $0.lowercased().contains(genre.rawValue.lowercased()) }
        }
    }
    
    func getLiveArtists() -> [Artist] {
        return artists.filter { $0.isLive }
    }
    
    func toggleFavorite(_ artistID: String) {
        if favoriteArtistIDs.contains(artistID) {
            favoriteArtistIDs.remove(artistID)
        } else {
            favoriteArtistIDs.insert(artistID)
        }
    }
    
    func isFavorite(_ artistID: String) -> Bool {
        return favoriteArtistIDs.contains(artistID)
    }
    
    func getFavoriteArtists() -> [Artist] {
        return artists.filter { favoriteArtistIDs.contains($0.id) }
    }
    
    func getEvent(at location: Location.Coordinate) -> MusicEvent? {
        return events.first { event in
            abs(event.location.coordinate.latitude - location.latitude) < 0.001 &&
            abs(event.location.coordinate.longitude - location.longitude) < 0.001
        }
    }
}

struct User {
    let id: String
    let name: String
    let email: String
    
    var initials: String {
        let components = name.components(separatedBy: " ")
        let initials = components.compactMap { $0.first }.map { String($0) }
        return initials.prefix(2).joined().uppercased()
    }
}
