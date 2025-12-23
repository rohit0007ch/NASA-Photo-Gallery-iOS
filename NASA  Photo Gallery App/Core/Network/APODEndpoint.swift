//
//  APODEndpoint.swift
//  NASA  Photo Gallery App
//
//  Created by ROHIT on 22/12/25.
//
import Foundation

enum APODEndpoint {
    static let baseURL = "https://api.nasa.gov/planetary/apod"

    static func url(for date: String?) -> URL? {
        var components = URLComponents(string: baseURL)
        components?.queryItems = [
            URLQueryItem(name: "api_key", value: "DEMO_KEY"),
            URLQueryItem(name: "date", value: date)
        ]
        return components?.url
    }
}
