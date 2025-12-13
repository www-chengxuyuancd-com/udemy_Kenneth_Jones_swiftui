//
//  LoopView.swift
//  LOTRConverter
//
//  Created by Jie Xu on 2025/12/13.
//

import SwiftUI

struct LoopView: View {
    var body: some View {
        Text("Before Loop")
        
        ForEach(0..<5) { _ in
            Text("Hello, World!")
        }
        
        Text("After Loop")
    }
}

#Preview {
    LoopView()
}
