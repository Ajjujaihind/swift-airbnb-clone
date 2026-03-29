//
//  MainTabView.swift
//  airbnb clone
//
//  Created by Ajay kumar on 26/02/26.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
     TabView
        {
            ExploreView().tabItem
            {
                Label("Explore", systemImage: "magnifyingglass")
            }
            WishListsView().tabItem
            {
                Label("Wishlists", systemImage: "heart")
            }
            ProfileView().tabItem
            {
                Label("Profile", systemImage: "person")
            }
        }
    }
}

#Preview {
    MainTabView()
}
