//
//  MicrophoneCard.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class MicrophoneCard: UIView {
    
    lazy var label = makeLabel("ON")

    init() {
        super.init(frame: .zero)

        backgroundColor = UIColor(hex: "#111111")
        layer.cornerRadius = 16
        layer.borderWidth = 2
        layer.borderColor = UIColor.gray.cgColor

        let title = makeLabel("Board Room\nMicrophone")
        


        let stack = UIStackView(arrangedSubviews: [
            title,
            label
        ])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }
    
    private func makeLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text = text
        l.textColor = .white
        l.numberOfLines = 2
        l.font = .systemFont(ofSize: 14, weight: .medium)
        return l
    }

    required init?(coder: NSCoder) { fatalError() }
}
