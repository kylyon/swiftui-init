//
//  ProfilView.swift
//  initSwitfUI
//
//  Created by MARIE-MAGDELAINE Kyllian on 03/11/2025.
//

import SwiftUI

struct EditButtonStyle: ButtonStyle {
    @State var stateEdit = false
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .background{
                if stateEdit{
                    Color(red: 0, green: 0, blue: 0.3)
                }else
                {
                    Color(red: 0, green: 0.5, blue: 0.5)
                }
            }
            .foregroundStyle(.white)
            .clipShape(Capsule())
            
    }
}

struct ProfilView : View {
    @State var user: ProfilViewModel
    
    @State var isEditable = false
    @State var buttonText = "Modifier"
    @State var buttonCSS = EditButtonStyle(stateEdit: false)
    
    var body: some View {
        VStack{
            Text("Profil").font(Font.title).bold()
            Image(user.photo)
                .resizable()
                .scaledToFill()
                .frame(width: 300, height: 300)
                .clipShape(Circle())
            
            HStack {
                TextField("Prénom", text: $user.firstname)
                    .disabled(!isEditable)
                    .textFieldStyle(.roundedBorder)
                TextField("Nom", text: $user.lastname)
                    .disabled(!isEditable)
                    .textFieldStyle(.roundedBorder)
            }.padding()
            
            
            Button(buttonText, systemImage: "square.and.pencil")
            {
                isEditable = !isEditable
                buttonText = isEditable ? "Enregistrer les modifications" : "Modifier"
            }
            .buttonStyle(buttonCSS)
            
            
        }
    }
}

#Preview {
    ProfilView(user: ProfilViewModel(), isEditable: false)
}
