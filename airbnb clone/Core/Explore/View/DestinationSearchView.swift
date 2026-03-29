//
//  DestinationSearchView.swift
//  airbnb clone
//
//  Created by Ajay kumar on 24/02/26.
//

import SwiftUI
enum DestinationSearchOptions
{
    case location
    case dates
    case guests
}
struct DestinationSearchView: View {
    @Binding var show: Bool
   
    @State private var selectedOption : DestinationSearchOptions = .location
    @State private var startDate: Date = Date()
    @State private var endDate :Date = Date()
    @State private var numGuests = 0
    
    @ObservedObject var viewModel : ExploreViewModel
    var body: some View {
        VStack
        {
            HStack{
                Button
                {
                    withAnimation( .snappy)
                    {
                        viewModel.updateListingForLocation()
                        show.toggle()
                    }
                } label: {
                    Image(systemName: "xmark.circle").imageScale( .large).foregroundStyle( .black)
                }
                
                Spacer()
                if !viewModel.searchLocation.isEmpty
                {
                    
                    Button
                    {
                        viewModel.searchLocation = ""
                        viewModel.updateListingForLocation()
                        
                    } label: {
                        Text("Clear")
                    }.foregroundStyle(.black).font(.subheadline).fontWeight(.semibold)
                }
            }.padding()
            
            VStack(alignment: .leading)
            {
                
                if selectedOption == .location
                {
                    Text("Where to?").font(.title2).fontWeight(.semibold)
                    HStack{
                        Image(systemName: "magnifyingglass").imageScale(.small)
                        
                        TextField("Search destinations", text: $viewModel.searchLocation)
                            .font(.subheadline)
                            .onSubmit {
                                viewModel.updateListingForLocation()
                                show.toggle()
                            }
                    }.frame(height: 20)
                        .padding().overlay
                    {
                        RoundedRectangle(cornerRadius:  9).stroke(lineWidth: 1).foregroundStyle(Color(.systemGray4))
                    }
                }
                else{
                    CollapsedPickerView(title: "Where", descripation:  "Add destination")
                    
                }
                
            }
            .modifier(CollapsibleDestinationViewModier()).frame(height: selectedOption == .location ? 120 : 54)
            .onTapGesture {
                withAnimation(.snappy)
                {
                    selectedOption = .location
                }
            }
            
            
            // date selection
            VStack(alignment: .leading)
            {
                if selectedOption == .dates
                {
                    
                    
                    Text("When's your trip?").font(.title2).fontWeight(.semibold)
                    VStack
                    {
                        DatePicker("From", selection: $startDate , displayedComponents: .date)
                        Divider()
                        DatePicker("to", selection: $endDate , displayedComponents: .date)
                    }.foregroundStyle(.gray).font(.subheadline).fontWeight( .semibold)
                    
                    
                }
                else{
                    CollapsedPickerView(title: "When", descripation:  "Add dates")
                }
            }
            .modifier(CollapsibleDestinationViewModier()).frame(height: selectedOption == .dates ? 180 : 54)
                .onTapGesture {
                    withAnimation(.snappy)
                    {
                        selectedOption = .dates
                    }
                }
            
            
            // Num of guest
            
            VStack(alignment: .leading)
            {
                if selectedOption == .guests
                {
                    
                    Text("What's comming?").font(.title2).fontWeight(.semibold)
                    Stepper
                    {Text("\(numGuests) Adults")
                        
                    } onIncrement: {
                        numGuests+=1
                        
                    } onDecrement: {
                        guard numGuests > 0 else {return}
                        numGuests-=1
                        
                    }
                    
                    
                }
                else{
                    CollapsedPickerView(title:  "Who", descripation:  "Add Guests")
                }
            }.modifier(CollapsibleDestinationViewModier())
            .frame(height: selectedOption == .guests ? 120 : 54)
            
            .onTapGesture {
                withAnimation(.snappy)
                {
                    selectedOption = .guests
                }
            }
            
            Spacer()
        }
    }
}

#Preview {
    DestinationSearchView(show: .constant(false),viewModel: ExploreViewModel(service: ExploreService()))
}


struct CollapsibleDestinationViewModier: ViewModifier
{
    func body(content: Content) -> some View {
        content
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding()
            .shadow(radius: 10)
    }
}
struct CollapsedPickerView: View {
    let title : String
    let descripation : String
    var body: some View {
        VStack {
            HStack {
                Text(title)
                    .foregroundStyle(.gray)
                Spacer()
                Text(descripation)
            }
        }
        
    }
}
