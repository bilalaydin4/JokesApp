//
//  SwiftUIView.swift
//  JokesApp
//
//  Created by Bilal AYDIN on 24.10.2025.
//

import SwiftUI

struct MainView: View {
    
    @ObservedObject var jokesVM = JokesViewModel()
    
    var body: some View {
        
        NavigationStack {
            
            List (jokesVM.jokesArray){ element in
                HStack {
                    AsyncImage(url: URL(string: element.iconURL)) { image in
                        image
                            .shadow(radius: 5)
                    } placeholder: {
                        ProgressView()
                    }

                    Text(element.value).bold().font(.caption)
                }
                
                
                
            }
            .toolbar(content: {
                
                
                Button("Get a new joke"){
                    
                    // Alamofire
                    jokesVM.fetchJokesAlamofire()
                    
                    // escaping
                   // jokesVM.fetchJokesEscaping(url: URL(string: "https://api.chucknorris.io/jokes/random")!)
                    
                    // async await
                   /* Task {
                        await jokesVM.fetchJokesAsync(url: URL(string: "https://api.chucknorris.io/jokes/random")!)
                    }*/
                }
                
            })
            .navigationTitle("Jokes App")
            
            // Alamofire
            .onAppear() {
                jokesVM.fetchJokesAlamofire()
            }
            
            // Async await
           /* .task {
               await jokesVM.fetchJokesAsync(url: URL(string: "https://api.chucknorris.io/jokes/random")!)
            }*/
            
            // escaping
            /*.onAppear {
                jokesVM.fetchJokesEscaping(url: URL(string: "https://api.chucknorris.io/jokes/random")!)
            }*/
        }
        
       
    }
}

#Preview {
    MainView()
}
