//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/5.
//

import SwiftUI
import TipKit

struct ContentView: View {
    
    @State var showExchangeInfo = false
    @State var showSelectCurrency = false
    
    @State var leftAmount = ""
    @State var rightAmount = ""
    
    @State var leftCurrency = {
        let rawLeftCurrencyValue = UserDefaults.standard.double(forKey: "leftCurrency")
        
        // 检查是否是默认值（未设置时 UserDefaults 返回 0.0）
        if rawLeftCurrencyValue != 0.0 {
            // 这里需要根据你的 Currency 类型的具体实现来调整
            // 如果 Currency 有 rawValue 初始化器
            return Currency(rawValue: rawLeftCurrencyValue) ?? Currency.silverPenny
        }
        
        return Currency.silverPenny
    }()
    @State var rightCurrency = {
        let rawRightCurrencyValue = UserDefaults.standard.double(forKey: "rightCurrency")
        
        // 检查是否是默认值（未设置时 UserDefaults 返回 0.0）
        if rawRightCurrencyValue != 0.0 {
            // 这里需要根据你的 Currency 类型的具体实现来调整
            // 如果 Currency 有 rawValue 初始化器
            return Currency(rawValue: rawRightCurrencyValue) ?? Currency.goldPenny
        }
        
        return Currency.goldPenny
    }()
    
    let currencyTip = CurrencyTip()
    
    @FocusState var leftTyping
    @FocusState var rightTyping
    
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
                            currencyTip.invalidate(reason: .actionPerformed)

                        }
                        .popoverTip(currencyTip, arrowEdge: .bottom)
                        
                        // bottom, Text Field
                        TextField("Amount", text: $leftAmount)
                            .textFieldStyle(.roundedBorder)
                            .focused($leftTyping)
                            
                        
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
                                
                                currencyTip.invalidate(reason: .actionPerformed)
                                
                                UserDefaults.standard.set(rightCurrency.rawValue, forKey: "rightCurrency")

                            }
                        
                        // bottom, Text Field
                        TextField("Amount", text: $rightAmount)
                            .textFieldStyle(.roundedBorder)
                            .multilineTextAlignment(.trailing)
                            .focused($rightTyping)
                            
                    }
                    
                }.padding()
                    .background(.black.opacity(0.5))
                    .clipShape(.capsule)
                    .keyboardType(.decimalPad)
                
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
            .task {
                try? Tips.configure()
            }
            .onChange(of: leftAmount) {
                if leftTyping {
                    rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
                }
            }
            .onChange(of: rightAmount) {
                if rightTyping {
                    leftAmount = rightCurrency.convert(rightAmount, to:leftCurrency)
                }
            }
            .onChange(of: leftCurrency){
                leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
            }
            .onChange(of: rightCurrency){
                rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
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
