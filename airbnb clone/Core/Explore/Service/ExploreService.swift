//
//  ExploreService.swift
//  airbnb clone
//
//  Created by Ajay kumar on 27/02/26.
//

import Foundation
class ExploreService {
    func fetchListings() async throws -> [Listing] {
    return DeveloperPreview().listings
    }
}
