//
//  Onboard2.swift
//  Plank-Er
//
//  Created by eko prasetyo on 24/04/26.
//

import SwiftUI

struct Onboard2: View {
    var body: some View {
      
        VStack(alignment: .leading, spacing: 24) {

            RoundedRectangle(cornerRadius: 40)
                .fill(Color(red: 3/255, green: 174/255, blue: 176/255))
                .frame(maxWidth: .infinity)
                .frame(height: 500)
                .overlay(
                    Image("Onboard2")
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 40))
                        .scaleEffect(1.6)
                        .offset(x: -25)
                        .offset(y: 55)
                )
                .clipped()

            VStack(alignment: .leading) {
                Text("How the app track")
                Text("your plank pose")
            }
            .font(.largeTitle)
            .bold()
            .foregroundColor(Color(uiColor: .darkGray))

            Spacer()

            HStack {
                Spacer()

                NavigationLink(destination: Onboard3()) {
                    Text("Next")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 350, height: 50)
                        .background(Color(red: 3/255, green: 174/255, blue: 176/255), in: Capsule())
                }

                
            }
        }
        .padding(24)
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    Onboard2()
}
