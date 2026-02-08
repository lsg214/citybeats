//
//  ChatbotView.swift
//  AI Chatbot for Artist Recommendations
//

import SwiftUI

struct ChatbotView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var dataManager: DataManager
    @State private var messages: [ChatMessage] = [
        ChatMessage(text: "Hey! I'm your music discovery assistant 🎵 Tell me what genres you're into and I'll recommend some amazing artists performing in Austin!", isUser: false)
    ]
    @State private var inputText = ""
    @State private var showQuickReplies = true
    
    let quickGenres = ["Jazz", "Rock", "Electronic", "Soul", "Indie Folk", "Classical"]
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text("CITYBEATS AI")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(themeManager.currentTheme.textColor)
                Spacer()
                
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "E87461"), Color(hex: "F4A261")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 36, height: 36)
                    .overlay(
                        Image(systemName: "sparkles")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                    )
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 8)
            .background(themeManager.currentTheme.backgroundColor)
            
            // Messages
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(messages) { message in
                            MessageBubble(message: message)
                                .id(message.id)
                        }
                        
                        // Quick replies
                        if showQuickReplies {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Quick picks:")
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                                    .padding(.leading, 20)
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 12) {
                                        ForEach(quickGenres, id: \.self) { genre in
                                            Button(action: {
                                                sendQuickReply(genre)
                                            }) {
                                                Text(genre)
                                                    .font(.system(size: 14, weight: .medium))
                                                    .foregroundColor(themeManager.currentTheme.accentColor)
                                                    .padding(.horizontal, 16)
                                                    .padding(.vertical, 10)
                                                    .background(Color.white)
                                                    .cornerRadius(20)
                                                    .overlay(
                                                        RoundedRectangle(cornerRadius: 20)
                                                            .stroke(themeManager.currentTheme.accentColor, lineWidth: 1.5)
                                                    )
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 20)
                                }
                            }
                        }
                    }
                    .padding(.vertical, 16)
                }
                .background(Color(hex: "FAF3E0"))
                .onChange(of: messages.count) { _ in
                    if let lastMessage = messages.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }
            
            // Input bar
            HStack(spacing: 12) {
                TextField("Ask about artists or genres...", text: $inputText)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(24)
                
                Button(action: sendMessage) {
                    Circle()
                        .fill(themeManager.currentTheme.accentColor)
                        .frame(width: 48, height: 48)
                        .overlay(
                            Image(systemName: "arrow.up")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.white)
                        )
                }
                .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .opacity(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.5 : 1.0)
            }
            .padding()
            .background(themeManager.currentTheme.backgroundColor)
        }
        .background(Color(hex: "FAF3E0"))
    }
    
    func sendMessage() {
        let trimmedText = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedText.isEmpty else { return }
        
        // Add user message
        let userMessage = ChatMessage(text: trimmedText, isUser: true)
        messages.append(userMessage)
        inputText = ""
        showQuickReplies = false
        
        // Generate bot response
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            let botResponse = generateResponse(for: trimmedText)
            messages.append(botResponse)
        }
    }
    
    func sendQuickReply(_ genre: String) {
        inputText = genre
        sendMessage()
    }
    
    func generateResponse(for input: String) -> ChatMessage {
        let lowercased = input.lowercased()
        
        // Jazz recommendations
        if lowercased.contains("jazz") {
            let jazzArtists = dataManager.artists.filter { artist in
                artist.genres.contains { $0.lowercased().contains("jazz") }
            }
            if !jazzArtists.isEmpty {
                let artist = jazzArtists.first!
                return ChatMessage(
                    text: "Perfect! For jazz lovers, I highly recommend \(artist.stageName)! They're \(artist.isLive ? "performing live right now" : "a talented artist") with a \(String(format: "%.1f", artist.rating)) star rating. \(artist.bio)",
                    isUser: false,
                    artist: artist
                )
            }
        }
        
        // Soul recommendations
        if lowercased.contains("soul") || lowercased.contains("funk") {
            let soulArtists = dataManager.artists.filter { artist in
                artist.genres.contains { $0.lowercased().contains("soul") || $0.lowercased().contains("funk") }
            }
            if !soulArtists.isEmpty {
                let artist = soulArtists.first!
                return ChatMessage(
                    text: "Oh you're gonna love this! \(artist.stageName) brings incredible soul vibes! \(artist.isLive ? "🔴 They're LIVE now" : "Check them out") - \(artist.bio)",
                    isUser: false,
                    artist: artist
                )
            }
        }
        
        // Electronic recommendations
        if lowercased.contains("electronic") || lowercased.contains("edm") {
            let electronicArtists = dataManager.artists.filter { artist in
                artist.genres.contains { $0.lowercased().contains("electronic") }
            }
            if !electronicArtists.isEmpty {
                let artist = electronicArtists.first!
                return ChatMessage(
                    text: "Yes! Electronic music fan! You need to check out \(artist.stageName). \(artist.bio) Rating: \(String(format: "%.1f", artist.rating))⭐",
                    isUser: false,
                    artist: artist
                )
            }
        }
        
        // Indie Folk recommendations
        if lowercased.contains("indie") || lowercased.contains("folk") || lowercased.contains("acoustic") {
            let indieArtists = dataManager.artists.filter { artist in
                artist.genres.contains { $0.lowercased().contains("indie") || $0.lowercased().contains("folk") || $0.lowercased().contains("acoustic") }
            }
            if !indieArtists.isEmpty {
                let artist = indieArtists.first!
                return ChatMessage(
                    text: "I think you'll really vibe with \(artist.stageName)! \(artist.bio) They have \(artist.followers) followers and are highly rated at \(String(format: "%.1f", artist.rating)) stars!",
                    isUser: false,
                    artist: artist
                )
            }
        }
        
        // Rock recommendations
        if lowercased.contains("rock") {
            let rockArtists = dataManager.artists.filter { artist in
                artist.genres.contains { $0.lowercased().contains("rock") }
            }
            if !rockArtists.isEmpty {
                let artist = rockArtists.first!
                return ChatMessage(
                    text: "Rock on! 🎸 You should definitely see \(artist.stageName). \(artist.bio) Fans love them!",
                    isUser: false,
                    artist: artist
                )
            }
        }
        
        // Classical recommendations
        if lowercased.contains("classical") || lowercased.contains("symphony") {
            return ChatMessage(
                text: "Classical music brings such elegance to our streets! While we don't have any classical performers live right now, I can recommend checking out the local venues that often host classical musicians. Want me to suggest other genres you might enjoy?",
                isUser: false
            )
        }
        
        // Live artists
        if lowercased.contains("live") || lowercased.contains("now") || lowercased.contains("performing") {
            let liveArtists = dataManager.getLiveArtists()
            if !liveArtists.isEmpty {
                let artist = liveArtists.first!
                return ChatMessage(
                    text: "🔴 LIVE NOW: \(artist.stageName) is performing at \(artist.currentLocation?.name ?? "downtown")! \(artist.genres.joined(separator: ", ")) music. They're verified and have a \(String(format: "%.1f", artist.rating)) rating!",
                    isUser: false,
                    artist: artist
                )
            } else {
                return ChatMessage(
                    text: "No artists are live right now, but I can recommend some amazing performers you should follow! What genre interests you?",
                    isUser: false
                )
            }
        }
        
        // Default response with random artist
        if !dataManager.artists.isEmpty {
            let randomArtist = dataManager.artists.randomElement()!
            return ChatMessage(
                text: "Based on your interest, you might enjoy \(randomArtist.stageName)! They perform \(randomArtist.genres.joined(separator: " and ")) music. \(randomArtist.bio) Want to know more about a specific genre?",
                isUser: false,
                artist: randomArtist
            )
        }
        
        return ChatMessage(
            text: "I'm here to help you discover amazing street performers in Austin! Try asking me about specific genres like jazz, rock, electronic, soul, or indie folk!",
            isUser: false
        )
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
    var artist: Artist? = nil
}

struct MessageBubble: View {
    let message: ChatMessage
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        HStack {
            if message.isUser { Spacer() }
            
            VStack(alignment: message.isUser ? .trailing : .leading, spacing: 8) {
                Text(message.text)
                    .font(.system(size: 15))
                    .foregroundColor(message.isUser ? .white : .black)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        message.isUser ?
                        themeManager.currentTheme.accentColor :
                        Color.white
                    )
                    .cornerRadius(20)
                
                // Artist card if included
                if let artist = message.artist {
                    NavigationLink(destination: ArtistDetailView(artist: artist)) {
                        HStack(spacing: 12) {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color(hex: "E87461"), Color(hex: "F4A261")],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 50, height: 50)
                                .overlay(
                                    Image(systemName: "music.mic")
                                        .font(.system(size: 22))
                                        .foregroundColor(.white)
                                )
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(artist.stageName)
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.black)
                                
                                Text(artist.genres.prefix(2).joined(separator: " • "))
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                                
                                if artist.isLive {
                                    HStack(spacing: 4) {
                                        Circle().fill(Color.red).frame(width: 6, height: 6)
                                        Text("LIVE NOW")
                                            .font(.system(size: 11, weight: .bold))
                                            .foregroundColor(.red)
                                    }
                                }
                            }
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding(12)
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: Color.black.opacity(0.08), radius: 4, y: 2)
                    }
                }
            }
            .frame(maxWidth: 280, alignment: message.isUser ? .trailing : .leading)
            
            if !message.isUser { Spacer() }
        }
        .padding(.horizontal, 20)
    }
}
