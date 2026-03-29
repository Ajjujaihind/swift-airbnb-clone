//
//  ExploreView.swift
//  airbnb clone
//
//  Created by Ajay kumar on 22/02/26.
//

import SwiftUI

struct ExploreView: View {
    @State private var showDestinationSearchView = false
    @StateObject var ViewModel = ExploreViewModel(service: ExploreService())
    var body: some View {
        NavigationStack
        {
            if(showDestinationSearchView)
            {
                DestinationSearchView(show: $showDestinationSearchView, viewModel: ViewModel)
                
            }
            else{
                VStack
                {
                    SearchAndFilterBar().onTapGesture {
                        withAnimation(.snappy )
                        {
                            showDestinationSearchView.toggle()
                            
                        }
                    }
                    ScrollView()
                    {
                        
                        LazyVStack(spacing: 32)
                        {
                            ForEach(ViewModel.listings, id: \.self)
                            { listing in
                                NavigationLink(value: listing)
                                {
                                    ListingItemView(listing: listing).frame(height :400).clipShape(RoundedRectangle(cornerRadius: 10))
                                }
                            }
                        }.padding()
                    }
                    .navigationDestination(for:  Listing.self)
                    { listing in
                        ListingDetailView(listing: listing).navigationBarBackButtonHidden()
                    }
                }
            }
        }
    }
}

#Preview {
    ExploreView()
}
