//
//  IconToggleView.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class IconToggleView: UIControl {

    private let iconView = UIImageView()
    var isOn: Bool = false {
        didSet { updateState() }
    }

    init(systemIcon: String, initialOn: Bool) {
        super.init(frame: .zero)

        isOn = initialOn

        backgroundColor = UIColor(hex: "#121212")
        layer.cornerRadius = 28
        layer.borderWidth = 2

        iconView.image = UIImage(systemName: systemIcon)
        iconView.tintColor = .white
        iconView.translatesAutoresizingMaskIntoConstraints = false

        addSubview(iconView)

        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: 56),
            heightAnchor.constraint(equalToConstant: 56),

            iconView.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])

        addTarget(self, action: #selector(toggle), for: .touchUpInside)
        updateState()
    }

    @objc private func toggle() {
        isOn.toggle()
    }

    private func updateState() {
        layer.borderColor = (isOn ? UIColor.green : UIColor.red).cgColor
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
