//
//  ListingDetailView.swift
//  airbnb clone
//

import SwiftUI
import MapKit

struct ListingDetailView: View {
    
    var listing: Listing
    @Environment(\.dismiss) var dismiss
//    @State private var cameraPosition : MapCameraPosition
//    
//    init(listing: Listing)
//    {
//        
//    }
    var body: some View {
        
        ScrollView {
            
            // MARK: - Image Carousel + Back Button
            ZStack(alignment: .topLeading) {
                
                ListingItemCarouselView(listing: listing)
                    .frame(height: 300)
                
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.black)
                        .background {
                            Circle()
                                .fill(.white)
                                .frame(width: 32, height: 32)
                        }
                        .padding(32)
                }
            }
            
            // MARK: - Title Section
            VStack(alignment: .leading, spacing: 8) {
                
                Text(listing.title)
                    .font(.title)
                    .fontWeight(.semibold)
                
                VStack(alignment: .leading, spacing: 4) {
                    
                    HStack {
                        Image(systemName: "star.fill")
                        Text(String(format: "%.2f", listing.rating))
                        Text("-")
                        Text("\(Int.random(in: 20...150)) reviews")
                            .underline()
                            .fontWeight(.semibold)
                    }
                    .foregroundStyle(.black)
                    
                    Text("\(listing.city), \(listing.state)")
                }
                .font(.caption)
                
            }
            .padding(.horizontal)
            
            Divider()
            
            // MARK: - Host Info
            HStack {
                
                VStack(alignment: .leading, spacing: 4) {
                    
                    Text("Entire \(listing.type.description) hosted by \(listing.ownerName)")
                        .font(.headline)
                    
                    HStack {
                        Text("\(listing.numberOfGuests) Guests ·")
                        Text("\(listing.numberOfBedrooms) Bedrooms ·")
                        Text("\(listing.numberOfBeds) Beds ·")
                        Text("\(listing.numberOfBathrooms) Baths")
                    }
                    .font(.caption)
                }
                
                Spacer()
                
                Image(systemName: "person.circle")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 64, height: 64)
                    .clipShape(Circle())
            }
            .padding()
            
            Divider()
            
            // MARK: - Features
            VStack(alignment: .leading, spacing: 16) {
                
                ForEach(listing.features) { feature in
                    
                    HStack(spacing: 12) {
                        
                        Image(systemName: feature.imageName)
                        
                        VStack(alignment: .leading) {
                            Text(feature.title)
                                .font(.footnote)
                                .fontWeight(.semibold)
                            
                            Text(feature.subtitle)
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                        
                        Spacer()
                    }
                }
            }
            .padding()
            
            Divider()
            
            // MARK: - Bedrooms
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Where you'll sleep")
                    .font(.headline)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    
                    HStack(spacing: 16) {
                        
                        ForEach(1...listing.numberOfBedrooms, id: \.self) { bedroom in
                            
                            VStack(alignment: .leading) {
                                Image(systemName: "bed.double")
                                Text("Bedroom \(bedroom)")
                            }
                            .frame(width: 132, height: 100)
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(lineWidth: 1)
                                    .foregroundStyle(.gray)
                            }
                        }
                    }
                }
                .scrollTargetBehavior(.paging)
            }
            .padding()
            
            Divider()
            
            // MARK: - Amenities
            VStack(alignment: .leading, spacing: 16) {
                
                Text("What this place offers")
                    .font(.headline)
                
                ForEach(listing.amenities) { amenity in
                    
                    HStack {
                        Image(systemName: amenity.imageName)
                            .frame(width: 32)
                        
                        Text(amenity.title)
                            .font(.footnote)
                        
                        Spacer()
                    }
                }
            }
            .padding()
            
            Divider()
            
            // MARK: - Map
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Where you'll be")
                    .font(.headline)
                
                Map(position: .constant(
                    .region(
                        MKCoordinateRegion(
                            center: CLLocationCoordinate2D(
                                latitude: listing.latitude,
                                longitude: listing.longitude
                            ),
                            span: MKCoordinateSpan(
                                latitudeDelta: 0.01,
                                longitudeDelta: 0.01
                            )
                        )
                    )
                ))
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding()
        }
        .toolbar(.hidden, for: .tabBar)
        .ignoresSafeArea(edges: .top)
        .padding(.bottom, 80)
        
        // MARK: - Bottom Reserve Bar
        .overlay(alignment: .bottom) {
            
            VStack {
                Divider()
                
                HStack {
                    
                    VStack(alignment: .leading) {
                        Text("$\(listing.pricePerNight)")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        
                        Text("per night before tax")
                            .font(.footnote)
                        
                        Text("Feb 14 - 20")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .underline()
                    }
                    
                    Spacer()
                    
                    Button {
                        print("Reserve tapped")
                    } label: {
                        Text("Reserve")
                            .foregroundStyle(.white)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .frame(width: 140, height: 40)
                            .background(.pink)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
                .padding(.horizontal, 32)
                .padding(.vertical, 10)
            }
            .background(.white)
        }
    }
}

#Preview {
    ListingDetailView(
        listing: DeveloperPreview.shared.listings[0]
    )
}
