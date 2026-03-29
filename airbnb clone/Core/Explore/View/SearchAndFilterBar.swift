//
//  SearchAndFilterBar.swift
//  airbnb clone
//
//  Created by Ajay kumar on 22/02/26.
//

import SwiftUI

struct SearchAndFilterBar: View {
    var body: some View {
        HStack
        {
            Image(systemName: "magnifyingglass")
            
            VStack(alignment: .leading)
            {
                Text("Where To?").font(.footnote).fontWeight(.semibold)
                Text("AnyWhere- Any Week - Add Guest").font(.footnote).fontWeight(.semibold)
            }
            Spacer()
            Button( action:  {}, label:
                        {
                Image(systemName: "line.3.horizontal.decrease.circle")
                
            })
            
            
        }.padding(.horizontal).padding(.vertical, 10).overlay
        {
            Capsule().stroke(lineWidth: 0.5).foregroundStyle(Color(.systemGray4)).shadow(color: .black.opacity(0.4) ,radius: 2, )
        }.padding()
    }
}

#Preview {
    SearchAndFilterBar()
}
