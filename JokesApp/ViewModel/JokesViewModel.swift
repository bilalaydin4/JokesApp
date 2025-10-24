//
//  JokesViewModel.swift
//  JokesApp
//
//  Created by Bilal AYDIN on 24.10.2025.
//

import Foundation
import Combine


class JokesViewModel: ObservableObject {
    
    @Published var jokesArray = [JokesModel]()
    let webService = WebService()
    
    func fetchJokes(url: URL) {
        webService.downloadJokes(url: url) { result in
            switch result {
            case .success(let joke):
                DispatchQueue.main.async {
                    self.jokesArray.append(joke)
                    print(joke)
                }
                
            case .failure(let error):
                switch error {
                case .parsingError:
                    print("Parsing Error")
                case .serverError:
                    print("Server Error")
                }
            }
        }
    }
    
    
}
