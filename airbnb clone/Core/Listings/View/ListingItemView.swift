//
//  ListingView.swift
//  airbnb clone
//
//  Created by Ajay kumar on 22/02/26.
//

import SwiftUI

struct ListingItemView: View {
    var listing : Listing
    var body: some View {
        VStack(spacing: 8,)
        {
            // Image
            ListingItemCarouselView(listing: listing).frame(height: 300).clipShape(RoundedRectangle(cornerRadius: 10))
            
            //listing detail
            HStack(alignment: .top)
            {
                //Detail
                VStack(alignment: .leading)
                {
                    Text("\(listing.city)").fontWeight(.semibold).foregroundStyle(.black)
                    Text("12 Km Away").foregroundStyle(.gray)
                    Text("Feb 7 - 26 ").foregroundStyle(.gray)
                    HStack()
                    {
                        Text("\(listing.pricePerNight)").fontWeight(.semibold)
                        Text("Night")
                        
                    }.foregroundStyle(.black)
                }
                
                //Rating
                Spacer()
                HStack
                {
                    Image(systemName: "star.fill")
                    Text("\(listing.rating)")
                }.foregroundStyle(.black)
                
            }.font(.footnote)
        }
    }
}

#Preview {
    ListingItemView(listing: DeveloperPreview.shared.listings[0])
}
