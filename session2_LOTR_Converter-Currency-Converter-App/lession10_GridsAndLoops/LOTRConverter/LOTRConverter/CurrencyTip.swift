//
//  CurrencyTip.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/13.
//

import TipKit

struct CurrencyTip: Tip {
    var title = Text("Change Currency")
    
    var message: Text? = Text("You can tap the left or right currency to bring up the Select Currency screen")// nil
    
    var image: Image? = Image(systemName: "hand.tap.fill")
    
    
}
