//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/13.
//

import SwiftUI


struct SelectCurrency: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack {
                // Text
//                Text("Select the currency you are starting with: \(Currency.goldPiece.rawValue)")
                Text("Select the currency you are starting with:")
                    .fontWeight(.bold)
                    
                
                // Currency icons
                LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]) {
//                    CurrencyIcon(currencyImage: .goldpiece, currencyName: "Gold Piece")
//                    CurrencyIcon(currencyImage: .goldpiece, currencyName: "Gold Piece")
//                    CurrencyIcon(currencyImage: .goldpiece, currencyName: "Gold Piece")
//                    CurrencyIcon(currencyImage: .goldpiece, currencyName: "Gold Piece")
//                    CurrencyIcon(currencyImage: .goldpiece, currencyName: "Gold Piece")
                    
                    ForEach(Currency.allCases) { currency in
                        CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                    }
                }
                
                // Text
                Text("Select the currency you would like to convert to:")
                    .fontWeight(.bold)
                    
                
                // Currency icons
                
                // Done Button
                Button("Done") {
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
                
            }
            .padding()
            .multilineTextAlignment(.center)
        }
    }
}


#Preview {
    SelectCurrency()
}
