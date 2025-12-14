//
//  Currency.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/13.
//
import SwiftUI

enum Currency: Double, CaseIterable, Identifiable {
    case copperPenny = 6400    // default will be 0.000
    case silverPenny = 64    // default will be 1.000
    case silverPiece = 16   // default will be 2.000
    case goldPenny   = 4    // default will be 3.000
    case goldPiece   = 1   // default will be 4.000
    case diamond = 0.001
    
    var id: Currency {
//        rawValue
        self
    }
    // developer.apple.com/documentation
    var image: ImageResource {
        switch self {
        case .copperPenny:
                .copperpenny
        case .silverPenny:
                .silverpenny
        case .silverPiece:
                .silverpiece
        case .goldPenny:
                .goldpenny
        case .goldPiece:
                .goldpiece
        case .diamond:
                .diamond
        }
    }
    
    var name: String {
        switch self {
        case .copperPenny:
            "Copper Penny"
        case .silverPenny:
            "Silver Penny"
        case .silverPiece:
            "Silver Piece"
        case .goldPenny:
            "Gold Penny"
        case .goldPiece:
            "Gold Piece"
        case .diamond:
            "Diamond"
        }
    }
    
func convert(_ amountString: String, to currency: Currency) -> String {
        guard let doubleAmount = Double(amountString) else {
            return ""
        }
        let convertedAmount = (doubleAmount / self.rawValue) * currency.rawValue
        
                
        return String(format: "%.2f", convertedAmount)
    }
}
