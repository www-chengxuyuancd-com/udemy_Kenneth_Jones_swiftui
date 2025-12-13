//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/5.
//

import SwiftUI

struct ContentView: View {
    
    @State var showExchangeInfo = false
    @State var showSelectCurrency = false
    
    @State var leftAmount = ""
    @State var rightAmount = ""
    
    @State var leftCurrency = Currency.silverPenny
    @State var rightCurrency: Currency = .goldPenny
    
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
                            Image(leftCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 33)
                            
                            // text
                            Text(leftCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                        }.padding(.bottom, -5)
                            .onTapGesture {
                                showSelectCurrency.toggle()
                            }
                        
                        // bottom, Text Field
                        TextField("Amount", text: $leftAmount)
                            .textFieldStyle(.roundedBorder)
                            .onChange(of: leftAmount) {
                                rightAmount = leftCurrency.convert(amountString: leftAmount, currency: rightCurrency)
                            }
                        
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
                            Image(rightCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 33)
                            
                            // text
                            Text(rightCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                        }.padding(.bottom, -5)
                            .onTapGesture {
                                showSelectCurrency.toggle()
                            }
                        
                        // bottom, Text Field
                        TextField("Amount", text: $rightAmount)
                            .textFieldStyle(.roundedBorder)
                            .multilineTextAlignment(.trailing)
                    }
                    
                }.padding()
                    .background(.black.opacity(0.5))
                    .clipShape(.capsule)
                
                Spacer()
                
                // info
                
                HStack {
                    Spacer()
                    
                    Button {
                        showExchangeInfo.toggle()
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }.padding(.trailing)
                        
                }
                
            }
            .sheet(isPresented: $showExchangeInfo){
                ExchangeInfo()
            }
            .sheet(isPresented: $showSelectCurrency) {
                SelectCurrency(topCurrency: $leftCurrency, bottomCurrency: $rightCurrency)
            }
//            .border(.blue)
        }
    }
}

#Preview {
    ContentView(leftCurrency: .goldPenny, rightCurrency: .silverPenny)
}
