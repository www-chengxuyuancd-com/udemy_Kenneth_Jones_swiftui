//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/13.
//

import SwiftUI


struct SelectCurrency: View {
    @Environment(\.dismiss) var dismiss
    @Binding var topCurrency: Currency
    @Binding var bottomCurrency: Currency
    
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
                IconGrid(currency: $topCurrency)
                
                // Text
                Text("Select the currency you would like to convert to:")
                    .fontWeight(.bold)
                    .padding(.top)
                    
                
                // Currency icons
                IconGrid(currency: $bottomCurrency)

                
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
            .foregroundStyle(.black)
        }
        .onTapGesture {
            print("SelectCurrency topCurrency: \(topCurrency)")
            print("SelectCurrency bottomCurrency: \(bottomCurrency)")
            UserDefaults.standard.set(topCurrency.rawValue, forKey: "leftCurrency")
            let rawLeftCurrencyValue = UserDefaults.standard.double(forKey: "leftCurrency")
            print("leftCurrency -----------> \(rawLeftCurrencyValue)")
        }
    }
}


#Preview {
    @Previewable @State var topCurrency: Currency = .silverPenny
    @Previewable @State var bottomCurrency: Currency = .copperPenny
    SelectCurrency(topCurrency: $topCurrency, bottomCurrency: $bottomCurrency)
}
