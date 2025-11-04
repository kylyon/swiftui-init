//
//  ProductView.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//
import SwiftUI

struct ProductView: View {
    @State var product: ProductViewModel
    
    var body: some View {
        VStack{
            Text(product.name)
            Text("Prix \(product.price)")
            Text(product.description)
        }
    }
}
