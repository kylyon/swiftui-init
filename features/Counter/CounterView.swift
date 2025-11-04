//
//  ViewModelEx1.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

struct CounterView: View {
    @State var counter: CounterViewModel
    
    var body: some View {
        VStack{
            Text("Compteur : \(counter.value)")
            Button("+10", systemImage: "plus", action: counter.addTen)
            Button("Reset", systemImage: "arrow.trianglehead.counterclockwise" ,action: counter.reset)
            
        }
        .padding()
        
    }
}

#Preview {
    CounterView(counter: CounterViewModel())
}
