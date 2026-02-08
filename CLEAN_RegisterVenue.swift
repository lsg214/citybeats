//
//  CLEAN_RegisterVenue.swift
//  Register Venue - NO duplicate GenreChip or FlowLayout
//

import SwiftUI
import MapKit

struct RegisterVenueView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var themeManager: ThemeManager
    @State private var venueName = ""
    @State private var venueAddress = ""
    @State private var venueCapacity = ""
    @State private var selectedGenres: Set<String> = []
    @State private var venueDescription = ""
    @State private var showSuccessAlert = false
    
    let availableGenres = ["Jazz", "Rock", "Blues", "Country", "Electronic", "Folk", "Pop", "Classical", "Hip Hop", "R&B"]
    
    var body: some View {
        ZStack {
            Color(hex: "FAF3E0").ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.black)
                        }
                        Spacer()
                        Text("Register Venue")
                            .font(.system(size: 20, weight: .bold))
                        Spacer()
                        Color.clear.frame(width: 20)
                    }
                    .padding()
                    
                    // Austin skyline banner
                    ZStack {
                        LinearGradient(
                            colors: [Color(hex: "F4A261"), Color(hex: "E87461")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 160)
                        .cornerRadius(20)
                        
                        VStack(spacing: 10) {
                            Image(systemName: "building.2.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.white)
                            Text("Add Your Venue")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                            Text("Join the Austin music scene")
                                .font(.system(size: 15))
                                .foregroundColor(.white.opacity(0.95))
                        }
                    }
                    .padding(.horizontal)
                    
                    // Form fields
                    VStack(alignment: .leading, spacing: 24) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("VENUE NAME")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color(hex: "E87461"))
                            
                            TextField("e.g., The Continental Club", text: $venueName)
                                .font(.system(size: 16))
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("ADDRESS")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color(hex: "E87461"))
                            
                            TextField("Street address, Austin, TX", text: $venueAddress)
                                .font(.system(size: 16))
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("CAPACITY")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color(hex: "E87461"))
                            
                            TextField("Maximum capacity", text: $venueCapacity)
                                .font(.system(size: 16))
                                .keyboardType(.numberPad)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("MUSIC GENRES")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color(hex: "E87461"))
                            
                            FlowLayout(spacing: 10) {
                                ForEach(availableGenres, id: \.self) { genre in
                                    GenreChip(
                                        genre: genre,
                                        isSelected: selectedGenres.contains(genre),
                                        action: {
                                            if selectedGenres.contains(genre) {
                                                selectedGenres.remove(genre)
                                            } else {
                                                selectedGenres.insert(genre)
                                            }
                                        }
                                    )
                                }
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("DESCRIPTION")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color(hex: "E87461"))
                            
                            TextEditor(text: $venueDescription)
                                .font(.system(size: 16))
                                .frame(height: 120)
                                .padding(8)
                                .background(Color.white)
                                .cornerRadius(12)
                        }
                        
                        Button(action: {
                            if !venueName.isEmpty && !venueAddress.isEmpty {
                                showSuccessAlert = true
                            }
                        }) {
                            Text("Register Venue")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    (!venueName.isEmpty && !venueAddress.isEmpty) ?
                                    Color(hex: "E87461") : Color.gray.opacity(0.5)
                                )
                                .cornerRadius(16)
                        }
                        .disabled(venueName.isEmpty || venueAddress.isEmpty)
                        .padding(.top, 20)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 100)
                }
            }
        }
        .navigationBarHidden(true)
        .alert("Venue Registered!", isPresented: $showSuccessAlert) {
            Button("Done") {
                dismiss()
            }
        } message: {
            Text("Your venue '\(venueName)' has been successfully registered!")
        }
    }
}
