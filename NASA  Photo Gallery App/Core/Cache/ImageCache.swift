//
//  ImageCache.swift
//  NASA  Photo Gallery App
//
//  Created by ROHIT on 22/12/25.
//

import UIKit

final class ImageCache {
    static let shared = NSCache<NSString, UIImage>()
}
