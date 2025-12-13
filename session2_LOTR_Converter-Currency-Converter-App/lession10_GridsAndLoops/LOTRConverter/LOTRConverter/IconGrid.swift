//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/13.
//

import SwiftUI

struct IconGrid: View {
    @Binding var currency: Currency
    
    var body: some View {
        
        // Currency icons
        LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]) {
            
            ForEach(Currency.allCases) { currency in
                if self.currency == currency {
                    CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                        .shadow(color: .black, radius: 10)
                        .overlay {
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(lineWidth: 3)
                                .opacity(0.5)
                        }
                } else {
                    CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                        .onTapGesture {
                            self.currency = currency
                            print("IconGrid Currency: \(self.currency)")
                        }
                }
                
            }
        }
        
    }
}

#Preview {
    @Previewable @State var currency = Currency.copperPenny
    IconGrid(currency: $currency)
}
