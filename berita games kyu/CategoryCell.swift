//
//  CategoryCell.swift
//  berita games kyu
//
//  Created by Bagas Pangestu on 22/09/25.
//

import UIKit

class CategoryCell: UICollectionViewCell {
    
    static let identifier = "CategoryCell"
    
    private let categoryLabel: UILabel = {
       let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        contentView.addSubview(categoryLabel)
        
        NSLayoutConstraint.activate([
            categoryLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            categoryLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            categoryLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            categoryLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
    }
    
    func configure(with title: String, isSelected: Bool) {
        categoryLabel.text = title
        
        if isSelected {
            contentView.backgroundColor = .systemOrange
            categoryLabel.textColor = .white
            contentView.layer.cornerRadius = 18
        } else {
            contentView.backgroundColor = UIColor(white: 0.95, alpha: 1.0)
            categoryLabel.textColor = .darkGray
            contentView.layer.cornerRadius = 18
        }
    }
    
}
