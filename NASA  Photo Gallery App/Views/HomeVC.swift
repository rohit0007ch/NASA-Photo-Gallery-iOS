import UIKit

final class HomeVC: UIViewController {

    private let viewModel = APODViewModel()

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let imageView = UIImageView()
    private let titleLabel = UILabel()
    private let dateLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let datePicker = UIDatePicker()
    private let loader = UIActivityIndicatorView(style: .large)

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
        viewModel.fetchAPOD(for: nil)
    }

    // MARK: - Setup UI

    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "NASA APOD"

        configureUI()
        addSubviews()
        applyConstraints()
    }

    private func configureUI() {
        datePicker.datePickerMode = .date
        datePicker.maximumDate = Date()
        datePicker.minimumDate = Date.minAPODDate
        datePicker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)

        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.isUserInteractionEnabled = true
        imageView.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(openDetail))
        )

        titleLabel.font = .boldSystemFont(ofSize: 22)
        titleLabel.numberOfLines = 0

        dateLabel.font = .systemFont(ofSize: 14)
        dateLabel.textColor = .secondaryLabel

        descriptionLabel.numberOfLines = 0
        descriptionLabel.font = .systemFont(ofSize: 16)

        loader.hidesWhenStopped = true
        loader.startAnimating()
    }

    // MARK: - Add Subviews

    private func addSubviews() {
        view.addSubview(scrollView)
        view.addSubview(loader)

        scrollView.addSubview(contentView)

        contentView.addSubview(imageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(dateLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(datePicker)

        [scrollView, contentView, imageView,
         titleLabel, dateLabel, descriptionLabel,
         datePicker, loader].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
    }

    // MARK: - Constraints

    private func applyConstraints() {
        NSLayoutConstraint.activate([

            // ScrollView
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            // ContentView
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            // Image
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.heightAnchor.constraint(equalToConstant: 300),

            // Title
            titleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            // Date
            dateLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 6),
            dateLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),

            // Description
            descriptionLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 12),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            // DatePicker
            datePicker.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 20),
            datePicker.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            datePicker.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),

            // Loader
            loader.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    // MARK: - ViewModel Binding

    private func bindViewModel() {
        viewModel.onUpdate = { [weak self] in
            self?.loader.stopAnimating()
            self?.updateUI()
        }

        viewModel.onError = { [weak self] message in
            self?.loader.stopAnimating()
            self?.showError(message)
        }
    }

    private func updateUI() {
        guard let apod = viewModel.apod else { return }

        titleLabel.text = apod.title
        dateLabel.text = apod.date
        descriptionLabel.text = apod.explanation

        if apod.mediaType == "image" {
            imageView.load(url: apod.url)
        } else {
            imageView.image = UIImage(systemName: "play.rectangle")
        }
    }

    // MARK: - Actions

    @objc private func dateChanged() {
        loader.startAnimating()
        viewModel.fetchAPOD(for: datePicker.date)
    }

    @objc private func openDetail() {
        guard let image = imageView.image else { return }
        navigationController?.pushViewController(
            ImageDetailVC(image: image),
            animated: true
        )
    }

    // MARK: - Error Alert

    private func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in
            self.viewModel.fetchAPOD(for: self.datePicker.date)
        })
        present(alert, animated: true)
    }
}

