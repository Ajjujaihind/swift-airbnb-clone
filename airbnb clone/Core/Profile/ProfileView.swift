//
//  ProfileView.swift
//  airbnb clone
//
//  Created by Ajay kumar on 26/02/26.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack {
            //Profile login view
            VStack(alignment:  .leading, spacing: 32) {
                VStack(alignment:  .leading, spacing: 8) {
                    Text("Profile").font(.largeTitle).fontWeight( .semibold)
                    Text("Log in to start planing you next trip")
                }
                
                Button
                {
                    
                } label: {
                    Text("Log In").foregroundStyle(.white)
                        .font(.subheadline).fontWeight(.semibold).frame(width: 360, height: 48).background(.pink).clipShape(RoundedRectangle(cornerRadius: 12))
                }
                
                HStack
                {
                    Text("Don't have account ?")
                    Text("Sign up").fontWeight( .semibold).underline()
                    
                }
            }
         
            VStack(spacing: 24)
            {
                ProfileOptionRowView(imageName: "gear", title: "Setting")
                ProfileOptionRowView(imageName: "gear", title: "Acessibility")
                ProfileOptionRowView(imageName: "questionmark.circle", title: "Visit the help center")
                
            }.padding(.vertical)
            
            
            
        }.padding()
    }
}

#Preview {
    ProfileView()
}
