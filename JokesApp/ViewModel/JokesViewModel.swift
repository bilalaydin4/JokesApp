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
    
    
    func fetchJokesAsync(url: URL) async{
        
        do {
            let jokes = try await webService.downloadJokesAsync(url: url)
            self.jokesArray.append(jokes)
                
        }catch {
            print(error.localizedDescription)
        }
    }
    
    func fetchJokesEscaping(url: URL) {
        webService.downloadJokesEscaping(url: url) { result in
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
                case .noData:
                    print("No Data")
                }
            }
        }
    }
    
    
}
