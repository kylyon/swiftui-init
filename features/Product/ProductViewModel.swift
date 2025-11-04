//
//  Product.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

@Observable
class ProductViewModel: Identifiable{
    var id: UUID
    var name: String = "Produit"
    var price: Int = 10
    var description: String = "Up produit plutôt sympathique"
    
    init(name: String, price: Int, description: String) {
        self.id = UUID()
        self.name = name
        self.price = price
        self.description = description
    }
}

var products = [
    ProductViewModel(name: "Pomme", price: 5, description: "Une pomme"),
    ProductViewModel(name: "Poire", price: 4, description: "Une poire"),
    ProductViewModel(name: "Cahier", price: 10, description: "Un cahier"),
]
