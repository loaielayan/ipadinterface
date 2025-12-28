//
//  MicStatusView.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class MicStatusView: UIView {

    init() {
        super.init(frame: .zero)

        backgroundColor = UIColor(hex: "#1A1A1A")
        layer.cornerRadius = 20
        layer.borderWidth = 2
        layer.borderColor = UIColor.green.cgColor

        let icon = UIImageView(image: UIImage(systemName: "mic"))
        icon.tintColor = .white
        icon.translatesAutoresizingMaskIntoConstraints = false

        addSubview(icon)

        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: 40),
            heightAnchor.constraint(equalToConstant: 40),
            icon.centerXAnchor.constraint(equalTo: centerXAnchor),
            icon.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }
}
