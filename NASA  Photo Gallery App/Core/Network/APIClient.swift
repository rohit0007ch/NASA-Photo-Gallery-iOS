//
//  APIClient.swift
//  NASA  Photo Gallery App
//
//  Created by ROHIT on 22/12/25.
//

import Foundation
final class APIClient {

    static let shared = APIClient()

    func fetchAPOD(date: String?, completion: @escaping (Result<APOD, Error>) -> Void) {
        guard let url = APODEndpoint.url(for: date) else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }

            do {
                let apod = try JSONDecoder().decode(APOD.self, from: data)
                completion(.success(apod))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}

