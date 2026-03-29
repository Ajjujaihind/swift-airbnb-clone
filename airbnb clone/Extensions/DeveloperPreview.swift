//
//  DeveloperPreview.swift
//  airbnb clone
//
//  Created by Ajay kumar on 27/02/26.
//
import Foundation
import Foundation

class DeveloperPreview {
    static let shared = DeveloperPreview()
   
    
    var listings: [Listing] = [
        
        // MARK: - Mumbai Apartment
        Listing(
            id: UUID().uuidString,
            ownerUid: UUID().uuidString,
            ownerName: "Rahul Mehta",
            ownerImageUrl: "male-profile-photo",
            numberOfBedrooms: 3,
            numberOfBathrooms: 2,
            numberOfGuests: 5,
            numberOfBeds: 3,
            pricePerNight: 8500,
            latitude: 19.0760,
            longitude: 72.8777,
            imageURLs: [
                "https://images.pexels.com/photos/276724/pexels-photo-276724.jpeg",
                "https://images.pexels.com/photos/271624/pexels-photo-271624.jpeg",
                "https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg"
                
               
           
            ],
            address: "Marine Drive",
            city: "Mumbai",
            state: "Maharashtra",
            title: "Sea View Luxury Apartment in Mumbai",
            rating: 4.78,
            features: [.selfCheckIn, .superHost],
            amenities: [.wifi, .kitchen, .balcony, .tv, .office],
            type: .apartment
        ),

        // MARK: - Delhi House
        Listing(
            id: UUID().uuidString,
            ownerUid: UUID().uuidString,
            ownerName: "Anjali Sharma",
            ownerImageUrl: "female-profile-photo",
            numberOfBedrooms: 4,
            numberOfBathrooms: 3,
            numberOfGuests: 8,
            numberOfBeds: 4,
            pricePerNight: 7200,
            latitude: 28.6139,
            longitude: 77.2090,
            imageURLs: [
                "https://images.pexels.com/photos/259962/pexels-photo-259962.jpeg",
                "https://images.pexels.com/photos/186077/pexels-photo-186077.jpeg",
                "https://images.pexels.com/photos/106399/pexels-photo-106399.jpeg"
            ],
            address: "Connaught Place",
            city: "Delhi",
            state: "Delhi",
            title: "Spacious Heritage Home in Delhi",
            rating: 4.65,
            features: [.superHost],
            amenities: [.wifi, .kitchen, .laundry, .alarmSystem],
            type: .house
        ),

        // MARK: - Jaipur Villa
        Listing(
            id: UUID().uuidString,
            ownerUid: UUID().uuidString,
            ownerName: "Vikram Singh",
            ownerImageUrl: "male-profile-photo",
            numberOfBedrooms: 5,
            numberOfBathrooms: 4,
            numberOfGuests: 10,
            numberOfBeds: 5,
            pricePerNight: 12000,
            latitude: 26.9124,
            longitude: 75.7873,
            imageURLs: [
                "https://images.pexels.com/photos/2102587/pexels-photo-2102587.jpeg",
                "https://images.pexels.com/photos/37347/office-sitting-room-executive-sitting.jpg",
                "https://images.pexels.com/photos/259588/pexels-photo-259588.jpeg"
            ],
            address: "Malviya Nagar",
            city: "Jaipur",
            state: "Rajasthan",
            title: "Royal Rajasthani Villa with Pool",
            rating: 4.92,
            features: [.selfCheckIn, .superHost],
            amenities: [.wifi, .pool, .kitchen, .balcony],
            type: .villa
        ),

        // MARK: - Goa Beach House
        Listing(
            id: UUID().uuidString,
            ownerUid: UUID().uuidString,
            ownerName: "Neha Fernandes",
            ownerImageUrl: "female-profile-photo",
            numberOfBedrooms: 2,
            numberOfBathrooms: 2,
            numberOfGuests: 4,
            numberOfBeds: 2,
            pricePerNight: 9500,
            latitude: 15.2993,
            longitude: 74.1240,
            imageURLs: [
                "https://images.pexels.com/photos/261102/pexels-photo-261102.jpeg",
                "https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg",
                "https://images.pexels.com/photos/259588/pexels-photo-259588.jpeg"
            ],
            address: "Baga Beach",
            city: "Goa",
            state: "Goa",
            title: "Beachside House in Goa",
            rating: 4.88,
            features: [.selfCheckIn],
            amenities: [.wifi, .kitchen, .balcony, .tv],
            type: .house
        ),
    ]
}
