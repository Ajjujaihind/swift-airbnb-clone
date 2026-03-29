//
//  ExploreVieModel.swift
//  airbnb clone
//
//  Created by Ajay kumar on 27/02/26.
//
import Foundation
import Combine

@MainActor
class ExploreViewModel: ObservableObject {
    
    @Published var listings: [Listing] = []
    @Published var searchLocation = ""
    private let service: ExploreService
    private var listingsCopy = [Listing]()
    init(service: ExploreService) {
        self.service = service
        Task {await fetchListings()}
    }
    
    func fetchListings() async {
        do {
            listings = try await service.fetchListings()
            self.listingsCopy = listings
        } catch {
            print("DEBUG: Failed to fetch listings with error: \(error.localizedDescription)")
        }
    }
    func updateListingForLocation()
    {
        let filteredListings = listings.filter({
            $0.city.lowercased() == searchLocation.lowercased() || $0.state.lowercased() == searchLocation.lowercased()
        })
        self.listings = filteredListings.isEmpty ? listingsCopy : filteredListings
    }
}
