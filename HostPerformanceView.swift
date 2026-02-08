//
//  HostPerformanceView.swift
//  Host a Performance Screen - WITH WORKING CLOSE BUTTON
//

import SwiftUI
import MapKit

struct HostPerformanceView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var themeManager: ThemeManager
    @State private var performanceName = ""
    @State private var selectedGenre: MusicGenre = .all
    @State private var selectedLocation = "Congress Ave Bridge"
    @State private var selectedDate = Date()
    @State private var selectedTime = Date()
    @State private var goingLiveNow = false
    @State private var livestreamSession = false
    @State private var showGenrePicker = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Austin skyline header
                VStack(spacing: 0) {
                    ZStack {
                        // Gradient background
                        LinearGradient(
                            colors: [Color(hex: "F4A261"), Color(hex: "E87461")],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .frame(height: 280)
                        
                        // Austin skyline illustration
                        AustinSkylineIllustration()
                            .frame(height: 200)
                            .padding(.top, 40)
                        
                        // Top buttons
                        VStack {
                            HStack {
                                Button(action: { dismiss() }) {
                                    Circle()
                                        .fill(Color.white)
                                        .frame(width: 44, height: 44)
                                        .overlay(
                                            Image(systemName: "arrow.left")
                                                .font(.system(size: 16, weight: .semibold))
                                                .foregroundColor(Color(hex: "E87461"))
                                        )
                                }
                                
                                Spacer()
                                
                                Button(action: { dismiss() }) {
                                    Circle()
                                        .fill(Color.white)
                                        .frame(width: 44, height: 44)
                                        .overlay(
                                            Image(systemName: "xmark")
                                                .font(.system(size: 16, weight: .semibold))
                                                .foregroundColor(Color(hex: "E87461"))
                                        )
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 50)
                            
                            Spacer()
                            
                            // AUSTIN, TX badge
                            Text("AUSTIN, TX")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(Color(hex: "E87461"))
                                .padding(.horizontal, 20)
                                .padding(.vertical, 8)
                                .background(Color.white)
                                .cornerRadius(20)
                        }
                        .frame(height: 280)
                    }
                    
                    Spacer()
                }
                
                // Form content
                ScrollView {
                    VStack(spacing: 0) {
                        Spacer()
                            .frame(height: 220)
                        
                        VStack(alignment: .leading, spacing: 24) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Host a Performance")
                                    .font(.system(size: 32, weight: .bold))
                                Text("Set the stage in the Live Music Capital")
                                    .font(.system(size: 16))
                                    .foregroundColor(.gray)
                            }
                            .padding(.top, 20)
                            
                            // Performance Name
                            VStack(alignment: .leading, spacing: 8) {
                                Text("PERFORMANCE NAME")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(Color(hex: "E87461"))
                                
                                HStack {
                                    Image(systemName: "music.note")
                                        .foregroundColor(Color(hex: "E87461"))
                                    TextField("e.g., Sunset Saxophone Session", text: $performanceName)
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                            }
                            
                            // Genre
                            VStack(alignment: .leading, spacing: 8) {
                                Text("GENRE")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(Color(hex: "E87461"))
                                
                                Button(action: { showGenrePicker.toggle() }) {
                                    HStack {
                                        Image(systemName: "guitars.fill")
                                            .foregroundColor(Color(hex: "E87461"))
                                        Text(selectedGenre == .all ? "Select Genre" : selectedGenre.rawValue)
                                            .foregroundColor(selectedGenre == .all ? .gray : .black)
                                        Spacer()
                                        Image(systemName: "chevron.down")
                                            .foregroundColor(.gray)
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                                }
                            }
                            
                            // Location
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("LOCATION")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(Color(hex: "E87461"))
                                    Spacer()
                                    Text(selectedLocation)
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(Color(hex: "E87461"))
                                }
                                
                                // Mini map
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.white)
                                        .frame(height: 200)
                                    
                                    // Simplified map illustration
                                    Image(systemName: "map.fill")
                                        .font(.system(size: 60))
                                        .foregroundColor(Color(hex: "E87461").opacity(0.3))
                                    
                                    VStack {
                                        Spacer()
                                        HStack {
                                            Image(systemName: "mappin.circle.fill")
                                                .foregroundColor(Color(hex: "E87461"))
                                            Text("Lady Bird Lake Boardwalk")
                                                .font(.system(size: 14, weight: .medium))
                                            Spacer()
                                            Image(systemName: "location.fill")
                                                .foregroundColor(Color(hex: "E87461"))
                                        }
                                        .padding()
                                        .background(Color.white)
                                        .cornerRadius(12)
                                        .shadow(radius: 5)
                                        .padding()
                                    }
                                }
                            }
                            
                            // Date and Time
                            HStack(spacing: 16) {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("DATE")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(Color(hex: "E87461"))
                                    
                                    HStack {
                                        Image(systemName: "calendar")
                                            .foregroundColor(Color(hex: "E87461"))
                                        DatePicker("", selection: $selectedDate, displayedComponents: .date)
                                            .labelsHidden()
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                                }
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("START TIME")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(Color(hex: "E87461"))
                                    
                                    HStack {
                                        Image(systemName: "clock")
                                            .foregroundColor(Color(hex: "E87461"))
                                        DatePicker("", selection: $selectedTime, displayedComponents: .hourAndMinute)
                                            .labelsHidden()
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                                }
                            }
                            
                            // Toggle options
                            VStack(spacing: 16) {
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("Going Live Now?")
                                                .font(.system(size: 16, weight: .bold))
                                            Text("Notify fans immediately")
                                                .font(.system(size: 14))
                                                .foregroundColor(.gray)
                                        }
                                        Spacer()
                                        Toggle("", isOn: $goingLiveNow)
                                            .tint(Color(hex: "E87461"))
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                                }
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("Livestream Session")
                                                .font(.system(size: 16, weight: .bold))
                                            Text("Alert nearby users to tune in")
                                                .font(.system(size: 14))
                                                .foregroundColor(.gray)
                                        }
                                        Spacer()
                                        Toggle("", isOn: $livestreamSession)
                                            .tint(Color(hex: "E87461"))
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(12)
                                }
                            }
                            
                            // Submit button
                            Button(action: { dismiss() }) {
                                HStack(spacing: 8) {
                                    Text("GO LIVE & POST")
                                        .font(.system(size: 18, weight: .bold))
                                    Image(systemName: "dot.radiowaves.left.and.right")
                                        .font(.system(size: 18))
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 18)
                                .background(Color(hex: "E87461"))
                                .cornerRadius(16)
                            }
                            
                            Spacer(minLength: 100)
                        }
                        .padding(.horizontal, 20)
                    }
                }
                .background(Color(hex: "FAF3E0"))
            }
            .ignoresSafeArea()
            .navigationBarHidden(true)
            .sheet(isPresented: $showGenrePicker) {
                GenrePickerSheet(selectedGenre: $selectedGenre)
            }
        }
    }
}

struct AustinSkylineIllustration: View {
    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Buildings with different heights and colors
                HStack(alignment: .bottom, spacing: 8) {
                    Rectangle()
                        .fill(Color(hex: "C9663D"))
                        .frame(width: 40, height: 100)
                    Rectangle()
                        .fill(Color(hex: "E87461"))
                        .frame(width: 50, height: 140)
                    VStack(spacing: 0) {
                        Path { path in
                            path.move(to: CGPoint(x: 0, y: 40))
                            path.addLine(to: CGPoint(x: 30, y: 0))
                            path.addLine(to: CGPoint(x: 60, y: 40))
                        }
                        .fill(Color(hex: "D4A574"))
                        Rectangle()
                            .fill(Color(hex: "D4A574"))
                            .frame(height: 120)
                    }
                    .frame(width: 60, height: 160)
                    Rectangle()
                        .fill(Color(hex: "B8947A"))
                        .frame(width: 45, height: 110)
                    Rectangle()
                        .fill(Color(hex: "9BA3A0"))
                        .frame(width: 55, height: 150)
                    Rectangle()
                        .fill(Color(hex: "7D8B8A"))
                        .frame(width: 40, height: 90)
                }
                .padding(.horizontal, 40)
            }
        }
    }
}

struct GenrePickerSheet: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedGenre: MusicGenre
    
    var body: some View {
        NavigationView {
            List(MusicGenre.allCases, id: \.self) { genre in
                Button(action: {
                    selectedGenre = genre
                    dismiss()
                }) {
                    HStack {
                        Text(genre.rawValue)
                        Spacer()
                        if selectedGenre == genre {
                            Image(systemName: "checkmark")
                                .foregroundColor(Color(hex: "E87461"))
                        }
                    }
                }
            }
            .navigationTitle("Select Genre")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(Color(hex: "E87461"))
                }
            }
        }
    }
}
