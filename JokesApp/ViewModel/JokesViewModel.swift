//
//  JokesViewModel.swift
//  JokesApp
//
//  Created by Bilal AYDIN on 24.10.2025.
//

import Foundation
import Combine
import Alamofire



class JokesViewModel: ObservableObject {
    
    @Published var  jokesArray = [JokesModel]()
    let webService = WebService()
    
    // Alamofire
    func fetchJokesAlamofire() {
        AF.request("https://api.chucknorris.io/jokes/random", method: .get).responseDecodable(of:JokesModel.self) { response in
            switch response.result {
            case .success(let joke):
                DispatchQueue.main.async {
                    self.jokesArray.append(joke)
                }
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
    
    
    // async
    func fetchJokesAsync(url: URL) async{
        
        do {
            let jokes = try await webService.downloadJokesAsync(url: url)
            DispatchQueue.main.async {
                self.jokesArray.append(jokes)
            }
        }catch {
            print(error.localizedDescription)
        }
    }
    // escaping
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
