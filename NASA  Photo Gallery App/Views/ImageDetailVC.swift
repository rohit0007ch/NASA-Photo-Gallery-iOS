//
//  ImageDetailVC.swift
//  NASA  Photo Gallery App
//
//  Created by ROHIT on 22/12/25.
//

import UIKit

final class ImageDetailVC: UIViewController, UIScrollViewDelegate {

    private let image: UIImage

    init(image: UIImage) {
        self.image = image
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()

        let scrollView = UIScrollView(frame: view.bounds)
        scrollView.maximumZoomScale = 4.0
        scrollView.minimumZoomScale = 1.0
        scrollView.delegate = self

        let imageView = UIImageView(image: image)
        imageView.frame = scrollView.bounds
        imageView.contentMode = .scaleAspectFit

        scrollView.addSubview(imageView)
        view.addSubview(scrollView)
    }

    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return scrollView.subviews.first
    }
}
