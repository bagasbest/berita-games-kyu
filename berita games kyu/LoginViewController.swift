//
//  LoginViewController.swift
//  berita games kyu
//
//  Created by Bagas Pangestu on 22/09/25.
//

import UIKit

class LoginViewController: UIViewController {
    
    private let gradientLayer = CAGradientLayer()
    
    private lazy var imageBanner: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.clipsToBounds = true
        imageView.image = UIImage(named: "ic_banner_login")
        return imageView
    }()
    
    private lazy var titleText: UILabel = {
        let label = UILabel()
        label.text = "Stay updated with our latest gaming news"
        label.textAlignment = .center
        label.textColor = .label
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        return label
    }()
    
    private lazy var subtitleText: UILabel = {
        let label = UILabel()
        label.text = "Get the latest news and updates on your favorite games"
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        return label
    }()
    
    private lazy var emailLoginButton: UIButton = {
        let button = UIButton(type: .system)
        
        var configuration = UIButton.Configuration.plain()
        configuration.title = "Login with Email"
        configuration.image = UIImage(systemName: "envelope.fill")
        configuration.imagePadding = 10
        configuration.imagePlacement = .leading
        configuration.baseForegroundColor = .label
        button.configuration = configuration
        
        button.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.layer.cornerRadius = 8
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.systemGray3.cgColor
        button.layer.masksToBounds = true
        return button
    }()
    
    private lazy var socialMediaSeparator: UIStackView = {
            let stackView = UIStackView()
            stackView.axis = .horizontal
            stackView.alignment = .center
            stackView.spacing = 10
            stackView.translatesAutoresizingMaskIntoConstraints = false

            let leftLine = UIView()
            leftLine.backgroundColor = .systemGray4
            leftLine.heightAnchor.constraint(equalToConstant: 1).isActive = true

            let label = UILabel()
            label.text = "or use social media"
            label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
            label.textColor = .systemGray
            label.setContentHuggingPriority(.required, for: .horizontal)

            let rightLine = UIView()
            rightLine.backgroundColor = .systemGray4
            rightLine.heightAnchor.constraint(equalToConstant: 1).isActive = true

            stackView.addArrangedSubview(leftLine)
            stackView.addArrangedSubview(label)
            stackView.addArrangedSubview(rightLine)

            leftLine.widthAnchor.constraint(equalTo: rightLine.widthAnchor).isActive = true
            
            return stackView
        }()
    
    private lazy var googleLoginButton: UIButton = {
        let button = UIButton(type: .system)
        
        var configuration = UIButton.Configuration.plain()
        configuration.title = "Login with Google"
        
        if let googleIcon = UIImage(named: "ic_google") {
            let iconSize = CGSize(width: 22, height: 22)
            configuration.image = googleIcon.resized(to: iconSize)
        }
        
        configuration.imagePadding = 10
        configuration.imagePlacement = .leading
        configuration.baseForegroundColor = .label
        
        button.configuration = configuration
        
        button.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)

        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.layer.cornerRadius = 8
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.systemGray3.cgColor
        button.layer.masksToBounds = true
        button.backgroundColor = .systemBackground
        return button
    }()
    
    private lazy var appleLoginButton: UIButton = {
           let button = UIButton(type: .system)
           
           var configuration = UIButton.Configuration.filled() // ✅ FIX: Use .filled() for solid buttons
           configuration.title = "Login with Apple"
           configuration.image = UIImage(systemName: "applelogo")
           configuration.imagePadding = 10
           configuration.baseForegroundColor = .white // ✅ FIX: White text/icon
           configuration.baseBackgroundColor = .black // ✅ FIX: Black background
           
           button.configuration = configuration
        
           button.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)

           
           button.translatesAutoresizingMaskIntoConstraints = false
           button.layer.cornerRadius = 8
           button.layer.masksToBounds = true
           return button
       }()
    
    private lazy var dontHaveAccountButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        let fullText = "Don't have account? Register"
        let attributedString = NSMutableAttributedString(string: fullText)
        
        // Default text color and font
        attributedString.addAttributes([
            .foregroundColor: UIColor.gray,
            .font: UIFont.systemFont(ofSize: 12, weight: .regular)
        ], range: NSRange(location: 0, length: fullText.count))
        
        // Highlight "Register"
        if let range = fullText.range(of: "Register") {
            let nsRange = NSRange(range, in: fullText)
            attributedString.addAttributes([
                .foregroundColor: UIColor.systemOrange,
                .font: UIFont.systemFont(ofSize: 12, weight: .bold)
            ], range: nsRange)
        }
        
        button.setAttributedTitle(attributedString, for: .normal)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .systemBackground
        
        [imageBanner, titleText, subtitleText, emailLoginButton, socialMediaSeparator, googleLoginButton, appleLoginButton, dontHaveAccountButton].forEach {
               view.addSubview($0)
           }
        
        NSLayoutConstraint.activate([
                // Image Banner
                imageBanner.topAnchor.constraint(equalTo: view.topAnchor),
                imageBanner.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                imageBanner.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                imageBanner.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 1/3),
                
                // Title Text
                titleText.topAnchor.constraint(equalTo: imageBanner.bottomAnchor, constant: 24), // Adjusted constant
                titleText.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                titleText.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                
                // Subtitle Text
                subtitleText.topAnchor.constraint(equalTo: titleText.bottomAnchor, constant: 16), // Adjusted constant
                subtitleText.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                subtitleText.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                
                // Email Login Button
                emailLoginButton.topAnchor.constraint(equalTo: subtitleText.bottomAnchor, constant: 32), // Adjusted constant
                emailLoginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                emailLoginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                emailLoginButton.heightAnchor.constraint(equalToConstant: 50),
                
                // Social Media Separator
                socialMediaSeparator.topAnchor.constraint(equalTo: emailLoginButton.bottomAnchor, constant: 24), // Adjusted constant
                socialMediaSeparator.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                socialMediaSeparator.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                
                // Google Login Button
                googleLoginButton.topAnchor.constraint(equalTo: socialMediaSeparator.bottomAnchor, constant: 24), // Adjusted constant
                googleLoginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                googleLoginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                googleLoginButton.heightAnchor.constraint(equalToConstant: 50),
                
                // Apple Login Button
                appleLoginButton.topAnchor.constraint(equalTo: googleLoginButton.bottomAnchor, constant: 12), // Adjusted constant
                appleLoginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                appleLoginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
                appleLoginButton.heightAnchor.constraint(equalToConstant: 50),
                
                // Don't Have Account Button
                dontHaveAccountButton.topAnchor.constraint(equalTo: appleLoginButton.bottomAnchor, constant: 24), // Adjusted constant
                dontHaveAccountButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
            ])
        
        setupGradient()
    }
    
    @objc private func loginButtonTapped() {
        let homeViewController = HomeViewController()
        homeViewController.modalPresentationStyle = .fullScreen
        present(homeViewController, animated: true)
    }
    
    private func setupGradient() {
        gradientLayer.colors = [
            UIColor.clear.cgColor,
            UIColor.systemBackground.withAlphaComponent(0.1).cgColor,
            UIColor.systemBackground.cgColor
        ]
        
        imageBanner.layer.addSublayer(gradientLayer)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = imageBanner.bounds
    }
}

extension UIImage {
    func resized(to size: CGSize) -> UIImage {
        return UIGraphicsImageRenderer(size: size).image { _ in
            draw(in: CGRect(origin: .zero, size: size))
        }
    }
}
