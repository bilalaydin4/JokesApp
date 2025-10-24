//
//  WebService.swift
//  JokesApp
//
//  Created by Bilal AYDIN on 24.10.2025.
//

import Foundation


class WebService {
    
    //
    func downloadJokes(url: URL, completion: @escaping (Result<JokesModel, WebServiceError>) -> ()) {
       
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
            }
        }.resume()
    }

    
    
}

enum WebServiceError: Error {
    case serverError
    case parsingError
}
