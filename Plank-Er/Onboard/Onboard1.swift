//
//  Onboard1.swift
//  Plank-Er
//
//  Created by eko prasetyo on 24/04/26.
//

import SwiftUI

struct Onboard1: View {
    var body: some View {
        
        NavigationStack {
            
            VStack(alignment: .leading, spacing: 24){
        
                RoundedRectangle(cornerRadius: 40)
                    .fill(Color(red: 3/255, green: 174/255, blue: 176/255))
                    .frame(maxWidth: .infinity)
                    .frame(height: 500)
                    .overlay(
                            Image("Onboard")
                                .resizable()
                                .scaledToFit()
                                .scaleEffect(0.8)

                        )
                
                    .clipped()
                
                
                VStack(alignment: .leading) {
                    Text("Track your")
                    Text("progress")
                }
                .font(.largeTitle)
                .bold()
                .foregroundColor(Color(uiColor: .darkGray))
                
                Spacer()
                
                HStack { //button next
                    
                    Spacer()
                    
                    NavigationLink(destination: {
                        Onboard2()
                    })
                    {
                        
                        Text("Next")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(width: 350, height: 50)
                            .background(Color(red: 3/255, green: 174/255, blue: 176/255), in: Capsule())
                            
                    }
                    
                    Spacer()
                }
            }
            .padding(24)
            
            
            }
        
        }

    }

    #Preview {
        Onboard1()
    }

