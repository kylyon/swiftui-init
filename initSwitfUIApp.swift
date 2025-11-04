//
//  initSwitfUIApp.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

@main
struct initSwitfUIApp: App {
    var body: some Scene {
        WindowGroup {
            ListPostView(listPostViewModel: ListPostViewModel())
            
        }
    }
}
