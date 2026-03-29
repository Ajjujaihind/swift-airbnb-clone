//
//  WishListsView.swift
//  airbnb clone
//
//  Created by Ajay kumar on 26/02/26.
//

import SwiftUI

struct WishListsView: View {
    var body: some View {
        NavigationStack
        {
            VStack(alignment: .leading, spacing: 32  )
            {
                VStack(alignment: .leading, spacing: 4  )
                {
                    Text("Login to view your wishlists ").font(.headline)
                    Text("You can create, view or edit the wishlists once you've login")
                    
                }
                Button
                {
                    
                } label: {
                    Text("Log In").foregroundStyle(.white)
                        .font(.subheadline).fontWeight(.semibold).frame(width: 360, height: 48).background(.pink).clipShape(RoundedRectangle(cornerRadius: 12))
                }
                Spacer()
                
            }.padding( )
            .navigationTitle("Wishlists")
        }
    }
}

#Preview {
    WishListsView()
}
