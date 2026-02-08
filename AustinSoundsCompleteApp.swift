//
//  AustinSoundsCompleteApp.swift
//  Complete iOS App for Austin Sounds
//  
//  A comprehensive street performer discovery platform
//

import SwiftUI
import MapKit

// MARK: - App Entry Point
@main
struct AustinSoundsApp: App {
    @StateObject private var themeManager = ThemeManager()
    @StateObject private var locationManager = LocationManager()
    @StateObject private var authManager = AuthManager()
    @StateObject private var dataManager = DataManager()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(themeManager)
                .environmentObject(locationManager)
                .environmentObject(authManager)
                .environmentObject(dataManager)
        }
    }
}

// MARK: - Root View
struct RootView: View {
    @EnvironmentObject var authManager: AuthManager
    
    var body: some View {
        Group {
            if authManager.isAuthenticated {
                MainTabView()
            } else {
                LoginView()
            }
        }
    }
}

// MARK: - Main Tab View
struct MainTabView: View {
    @State private var selectedTab = 0
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                DiscoverView()
                    .tag(0)
                
                NavigationView {
                    MapView()
                }
                .tag(1)
                
                NavigationView {
                    ChatbotView()
                }
                .tag(2)
                
                ProfileView()
                    .tag(3)
            }
            
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}

// MARK: - Custom Tab Bar
struct CustomTabBar: View {
    @Binding var selectedTab: Int
    @EnvironmentObject var themeManager: ThemeManager
    @State private var showHostPerformance = false
    
    var body: some View {
        HStack(spacing: 0) {
            TabBarButton(icon: "music.note", title: "DISCOVER", index: 0, selectedTab: $selectedTab)
            TabBarButton(icon: "map.fill", title: "MAP", index: 1, selectedTab: $selectedTab)
            
            Button(action: { showHostPerformance = true }) {
                ZStack {
                    Circle()
                        .fill(themeManager.currentTheme.accentColor)
                        .frame(width: 56, height: 56)
                    Image(systemName: "plus")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                }
            }
            .offset(y: -20)
            
            TabBarButton(icon: "sparkles", title: "AI CHAT", index: 2, selectedTab: $selectedTab)
            TabBarButton(icon: "person.fill", title: "PROFILE", index: 3, selectedTab: $selectedTab)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(
            themeManager.currentTheme.backgroundColor
                .shadow(color: Color.black.opacity(0.1), radius: 10, y: -5)
        )
        .fullScreenCover(isPresented: $showHostPerformance) {
            HostPerformanceView()
        }
    }
}

struct TabBarButton: View {
    let icon: String
    let title: String
    let index: Int
    @Binding var selectedTab: Int
    @EnvironmentObject var themeManager: ThemeManager
    
    var isSelected: Bool { selectedTab == index }
    
    var body: some View {
        Button(action: { selectedTab = index }) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                Text(title)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundColor(isSelected ? themeManager.currentTheme.accentColor : Color.gray.opacity(0.6))
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Messages View Placeholder (Legacy - replaced by ChatbotView)
struct MessagesView: View {
    var body: some View {
        ChatbotView()
    }
}
