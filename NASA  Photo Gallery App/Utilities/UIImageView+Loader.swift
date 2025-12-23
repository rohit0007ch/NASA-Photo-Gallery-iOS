//
//  UIImageView+Loader.swift
//  NASA  Photo Gallery App
//
//  Created by ROHIT on 22/12/25.
//

import UIKit

extension UIImageView {

    func load(url: String) {

        // 1. Check cache first
        if let cachedImage = ImageCache.shared.object(forKey: url as NSString) {
            self.image = cachedImage
            return
        }

        // 2. Download image
        guard let imageURL = URL(string: url) else { return }

        URLSession.shared.dataTask(with: imageURL) { data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else { return }

            // 3. Save to cache
            ImageCache.shared.setObject(image, forKey: url as NSString)

            // 4. Update UI on main thread
            DispatchQueue.main.async {
                self.image = image
            }
        }.resume()
    }
}
