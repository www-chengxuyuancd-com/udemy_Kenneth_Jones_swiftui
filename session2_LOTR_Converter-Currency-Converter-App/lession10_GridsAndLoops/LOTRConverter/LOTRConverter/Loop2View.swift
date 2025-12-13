//
//  Loop2View.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/13.
//

import SwiftUI

struct Loop2View: View {
    var body: some View {
        Text("Before Loop")
        
        ForEach(0..<5) { loop in
            Text("We're on loop \(loop)")
        }
        
        Text("After Loop")
    }
}

#Preview {
    Loop2View()
}
