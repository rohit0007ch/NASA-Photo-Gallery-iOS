//
//  APODViewModels.swift
//  NASA  Photo Gallery App
//
//  Created by ROHIT on 22/12/25.
//

import Foundation
final class APODViewModel {

    var onUpdate: (() -> Void)?
    var onError: ((String) -> Void)?

    private(set) var apod: APOD?

    func fetchAPOD(for date: Date?) {
        let dateString = date?.formatted()

        APIClient.shared.fetchAPOD(date: dateString) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let apod):
                    self?.apod = apod
                    self?.onUpdate?()
                case .failure:
                    
                    self?.onError?("Failed to load data")
                }
            }
        }
    }
}

