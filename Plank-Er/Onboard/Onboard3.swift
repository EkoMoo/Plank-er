//
//  Onboard3.swift
//  Plank-Er
//
//  Created by eko prasetyo on 24/04/26.
//

import SwiftUI

struct Onboard3: View {

    var body: some View {

        VStack(alignment: .leading, spacing: 24) {

            RoundedRectangle(cornerRadius: 40)
                .fill(Color(red: 3/255, green: 174/255, blue: 176/255))
                .frame(maxWidth: .infinity)
                .frame(height: 500)
                .overlay(
                    Image("Onboard3")
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 40))
                        .scaleEffect(1.6)
                        .offset(y: 55)
                )
                .clipped()

            VStack(alignment: .leading) {
                Text("Check out your plank results")
            }
            .font(.largeTitle)
            .bold()
            .foregroundColor(Color(uiColor: .darkGray))

            Spacer()

            HStack {
                Spacer()

                NavigationLink(destination: ChooseTier()) {
                    Text("Get Started")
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
    Onboard3()
}
