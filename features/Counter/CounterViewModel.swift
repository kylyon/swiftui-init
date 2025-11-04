//
//  CounterViewModel.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

@Observable
class CounterViewModel {
    var value = 0
    
    func reset(){
        value = 0
    }
    
    func addTen()
    {
        value += 10
    }
}
