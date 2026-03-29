//
//  ListingItemCarouselView.swift
//  airbnb clone
//
//  Created by Ajay kumar on 23/02/26.
//

import SwiftUI

struct ListingItemCarouselView: View {
    var listing : Listing
    var body: some View {
        TabView
        {
            ForEach(listing.imageURLs, id: \.self)
            {
                imageUrl in
                AsyncImage(url: URL(string: imageUrl))
                
                
            }
        }
       .tabViewStyle(.page)
    }
}

#Preview {
    ListingItemCarouselView(listing: DeveloperPreview.shared.listings[0])
}
