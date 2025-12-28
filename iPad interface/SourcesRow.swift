//
//  SourcesRow.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class SourcesRow: UIView {

    private let collectionView: UICollectionView

    private let sources: [SourceItem] = [
        SourceItem(title: "HDMI Cable", imageName: "hdmi"),
        SourceItem(title: "Clickshare", imageName: "clickshare"),
        SourceItem(title: "Apple TV", imageName: "appletv"),
        SourceItem(title: "MTR", imageName: "mtr")
    ]

    override init(frame: CGRect) {

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 16
        layout.itemSize = CGSize(width: 220, height: 120)

        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)

        super.init(frame: frame)

        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.translatesAutoresizingMaskIntoConstraints = false

        collectionView.register(SourceCell.self, forCellWithReuseIdentifier: "SourceCell")

        addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            heightAnchor.constraint(equalToConstant: 130)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - CollectionView

extension SourcesRow: UICollectionViewDataSource, UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return sources.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "SourceCell",
            for: indexPath
        ) as! SourceCell

        cell.configure(with: sources[indexPath.item])
        return cell
    }
}

struct SourceItem {
    let title: String
    let imageName: String
}

import UIKit

class SourceCell: UICollectionViewCell {

    private let imageView = UIImageView()
    private let titleLabel = UILabel()
    private let toggle = UISwitch()
    private let titleContainer = UIView()

    private let topOverlay = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func setupUI() {

        clipsToBounds = true
        layer.cornerRadius = 16
        backgroundColor = .black

        // 🔹 Image (covers full cell)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        contentView.addSubview(imageView)

        // 🔹 Top overlay
        topOverlay.translatesAutoresizingMaskIntoConstraints = false
        //topOverlay.backgroundColor = UIColor.black.withAlphaComponent(0.45)
        contentView.addSubview(topOverlay)
        
        titleContainer.translatesAutoresizingMaskIntoConstraints = false
        titleContainer.backgroundColor = .black
        titleContainer.layer.cornerRadius = 8
        titleContainer.clipsToBounds = true

        // 🔹 Title
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.textColor = .white
        titleLabel.backgroundColor = .black
        
        titleLabel.font = .systemFont(ofSize: 14, weight: .medium)

        // 🔹 Toggle
        toggle.translatesAutoresizingMaskIntoConstraints = false
        toggle.isOn = false

        topOverlay.addSubview(titleContainer)
        titleContainer.addSubview(titleLabel)
        topOverlay.addSubview(toggle)
        
        NSLayoutConstraint.activate([

            // Title container position
            titleContainer.leadingAnchor.constraint(equalTo: topOverlay.leadingAnchor, constant: 8),
            titleContainer.centerYAnchor.constraint(equalTo: topOverlay.centerYAnchor),

            // Label padding inside container
            titleLabel.topAnchor.constraint(equalTo: titleContainer.topAnchor, constant: 4),
            titleLabel.bottomAnchor.constraint(equalTo: titleContainer.bottomAnchor, constant: -4),
            titleLabel.leadingAnchor.constraint(equalTo: titleContainer.leadingAnchor, constant: 8),
            titleLabel.trailingAnchor.constraint(equalTo: titleContainer.trailingAnchor, constant: -8)
])

        NSLayoutConstraint.activate([

            // Image fills cell
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

            // Overlay at top
            topOverlay.topAnchor.constraint(equalTo: contentView.topAnchor),
            topOverlay.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            topOverlay.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            topOverlay.heightAnchor.constraint(equalToConstant: 44),

            // Title
            titleLabel.centerYAnchor.constraint(equalTo: topOverlay.centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: topOverlay.leadingAnchor, constant: 12),

            // Toggle
            toggle.centerYAnchor.constraint(equalTo: topOverlay.centerYAnchor),
            toggle.trailingAnchor.constraint(equalTo: topOverlay.trailingAnchor, constant: -12)
        ])
    }

    func configure(with item: SourceItem) {
        titleLabel.text = item.title

        imageView.image =
            UIImage(named: item.imageName)
            ?? UIImage(systemName: "tv.fill")

        imageView.tintColor = .darkGray
    }
}

