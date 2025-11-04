//
//  Post.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

struct Post: Codable, Identifiable
{
    let id: Int
    var title: String
    var body: String
}
