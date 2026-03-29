//
//  ProfileOptionRowView.swift
//  airbnb clone
//
//  Created by Ajay kumar on 26/02/26.
//

import SwiftUI

struct ProfileOptionRowView: View {
    let imageName: String
    let title : String
    var body: some View {
        VStack
        {
            HStack
            {
                Image(systemName: imageName)
                Text(title).font(.subheadline)
                Spacer()
                Image(systemName: "chevron.right")
            }
            Divider()
        }
    }
}

#Preview {
    ProfileOptionRowView(imageName: "gear", title:  "Setting")
}
