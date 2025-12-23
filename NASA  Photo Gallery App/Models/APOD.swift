//
//  APOD.swift
//  NASA  Photo Gallery App
//
//  Created by ROHIT on 22/12/25.
//

struct APOD: Decodable {
    let title: String
    let explanation: String
    let date: String
    let mediaType: String
    let url: String
    let hdurl: String?
    let copyright: String?

    enum CodingKeys: String, CodingKey {
        case title, explanation, date, url, hdurl, copyright
        case mediaType = "media_type"
    }
}
