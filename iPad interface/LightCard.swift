//
//  LightCard.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//
import UIKit

class LightCard: UIView {

    private var isOn = true
    lazy var label = makeLabel("100% Green")

    init() {
        super.init(frame: .zero)

        backgroundColor = UIColor(hex: "#111111")
        layer.cornerRadius = 16
        layer.borderWidth = 2
        updateBorder()

        let title = makeLabel("Board Room\nLights")
        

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

        addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(toggle)))
    }

    private func makeLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text = text
        l.textColor = .white
        l.numberOfLines = 2
        l.font = .systemFont(ofSize: 14, weight: .medium)
        return l
    }

    @objc private func toggle() {
        isOn.toggle()
        updateBorder()
    }

    private func updateBorder() {
        layer.borderColor = (isOn ? UIColor.gray : UIColor.gray).cgColor
        if isOn{
            label = makeLabel("100% Green")
        }else {
            label = makeLabel("OFF")
        }
        
    }

    required init?(coder: NSCoder) { fatalError() }
}
