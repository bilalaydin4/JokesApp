//
//  WebService.swift
//  JokesApp
//
//  Created by Bilal AYDIN on 24.10.2025.
//

import Foundation


class WebService {
    
    
    // with async await
    func downloadJokesAsync(url: URL) async throws -> JokesModel{
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        let joke = try JSONDecoder().decode(JokesModel.self, from: data)
        
        return joke
    }
    
    
    
    
    
    // with escaping
    func downloadJokesEscaping(url: URL, completion: @escaping (Result<JokesModel, WebServiceError>) -> ()) {
       
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let _ = error {
                completion(.failure(.serverError))
            } else if let data = data {
                let joke = try? JSONDecoder().decode(JokesModel.self, from: data)
                if let joke = joke {
                    completion(.success(joke))
                }else {
                    completion(.failure(.parsingError))
                }
            }else {
                completion(.failure(.noData))
            }
        }.resume()
    }

    
    
}

enum WebServiceError: Error {
    case serverError
    case parsingError
    case noData
}
