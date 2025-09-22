//
//  File.swift
//  berita games kyu
//
//  Created by Bagas Pangestu on 22/09/25.
//

import Foundation
import UIKit

class HomeViewController: UIViewController {
    
    // MARK: - Properties
    
    private let categories = ["All", "Cycling", "Basketball", "Football", "Tennis", "Running"]
    private var selectedCategoryIndex = 0
    
    // MARK: - UI Component
    
    
    private lazy var profileImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.image = UIImage(systemName: "person.circle.fill")
        imageView.tintColor = .darkGray
        imageView.layer.cornerRadius = 16
        return imageView
    }()
    
    private lazy var searchBarre: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        searchBar.placeholder = "Search"
        searchBar.searchBarStyle = .minimal
        // style the search field's background
        if let searchTextField = searchBar.searchTextField as? UITextField {
                    searchTextField.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
                    searchTextField.layer.cornerRadius = 18
                    searchTextField.clipsToBounds = true
                }
        return searchBar
    }()
    
    private lazy var notificationButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        let icon = UIImage(systemName: "bell", withConfiguration: UIImage.SymbolConfiguration(pointSize: 22, weight: .regular))
        button.tintColor = .black
        button.setImage(icon, for: .normal)
        
        let dot = UIView()
        dot.backgroundColor = .red
        dot.layer.cornerRadius = 10
        dot.translatesAutoresizingMaskIntoConstraints = false
        button.addSubview(dot)
        
        NSLayoutConstraint.activate([
            dot.trailingAnchor.constraint(equalTo: button.trailingAnchor, constant: -8),
            dot.topAnchor.constraint(equalTo: button.topAnchor, constant: 8),
            dot.widthAnchor.constraint(equalToConstant: 10),
            dot.heightAnchor.constraint(equalToConstant: 10)
        ])
        
        return button
    }()
    
    private lazy var categoryCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        layout.minimumInteritemSpacing = 10
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(CategoryCell.self, forCellWithReuseIdentifier: CategoryCell.identifier)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(profileImageView)
        view.addSubview(searchBarre)
        view.addSubview(notificationButton)
        view.addSubview(categoryCollectionView)
        
        let safeArea = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            // Profile Image View
            profileImageView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 10),
            profileImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            profileImageView.widthAnchor.constraint(equalToConstant: 40),
            profileImageView.heightAnchor.constraint(equalToConstant: 40),

            // Notification Button
            notificationButton.centerYAnchor.constraint(equalTo: profileImageView.centerYAnchor),
            notificationButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            notificationButton.widthAnchor.constraint(equalToConstant: 40),
            notificationButton.heightAnchor.constraint(equalToConstant: 40),

            // Search Bar
            searchBarre.centerYAnchor.constraint(equalTo: profileImageView.centerYAnchor),
            searchBarre.leadingAnchor.constraint(equalTo: profileImageView.trailingAnchor, constant: 10),
            searchBarre.trailingAnchor.constraint(equalTo: notificationButton.leadingAnchor, constant: -10),
            
            // Category Collection View
            categoryCollectionView.topAnchor.constraint(equalTo: profileImageView.bottomAnchor, constant: 15),
            categoryCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            categoryCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            categoryCollectionView.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
}

extension HomeViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categories.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CategoryCell.identifier, for: indexPath) as? CategoryCell else {
            fatalError("failed to dequeue cell")
        }
        
        let category = categories[indexPath.row]
        let isSelected = (indexPath.item == selectedCategoryIndex)
        cell.configure(with: category, isSelected: isSelected)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedCategoryIndex = indexPath.item
        collectionView.reloadData()
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
    }
}
