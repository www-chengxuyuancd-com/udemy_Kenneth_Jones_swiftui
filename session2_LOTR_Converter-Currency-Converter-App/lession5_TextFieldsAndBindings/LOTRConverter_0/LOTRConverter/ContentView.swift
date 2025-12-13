//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/5.
//

import SwiftUI

struct ContentView: View {
    
    @State var showExchangeInfo = false
    
    var body: some View {
        ZStack{
            // Background Image
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            
            //Other views
            VStack{
                // top image
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                
                // Currency Exchange text
                Text("Currenncy Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                
                
                // exchange calculator
                HStack {
                    // left
                    VStack {
                        // top
                        HStack {
                            // Image
                            Image(.silverpenny)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 33)
                            
                            // text
                            Text("Silver Piece")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        
                        // bottom, Text Field
                        
                    }
                    
                    // developer.app.com/sf-symbols
                    
                    // middle equal
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    // right
                    VStack {
                        HStack {
                            // Image
                            Image(.goldpenny)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 33)
                            
                            // text
                            Text("Gold Piece")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        
                        // bottom, Text Field
                        Text("Text Field")
                    }
                    
                }
                
                Spacer()
                
                // info
                
                HStack {
                    Spacer()
                    
                    Button {
                        showExchangeInfo.toggle()
                        print("showExchangeInfo value: \(showExchangeInfo)")
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }.padding(.trailing)
                }
                
            }
//            .border(.blue)
        }
    }
}

#Preview {
    ContentView()
}
