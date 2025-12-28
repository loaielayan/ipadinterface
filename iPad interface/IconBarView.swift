//
//  IconBarView.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class IconBarView: UIView {
    
    let lights = IconToggleView(systemIcon: "lightbulb", initialOn: true)
    let audio  = IconToggleView(systemIcon: "speaker.wave.2", initialOn: true)
    let mic    = IconToggleView(systemIcon: "mic", initialOn: true)
    let eye    = IconToggleView(systemIcon: "eye.slash", initialOn: false)
    
    var onIconTapped: ((SidebarSection) -> Void)?
    @objc private func lightsTapped()  {
        delegate?.iconBarView(self, didSelect: .lights, isOn: lights.isOn) }
    @objc private func audioTapped()   {delegate?.iconBarView(self, didSelect: .audio, isOn: audio.isOn) }
    @objc private func micTapped()     { delegate?.iconBarView(self, didSelect: .mic, isOn: mic.isOn) }
    @objc private func privacyTapped() { delegate?.iconBarView(self, didSelect: .privacy, isOn: eye.isOn) }
    
    weak var delegate : IconBarViewDelegate?

    override init(frame: CGRect) {
        super.init(frame: frame)

        backgroundColor = UIColor(hex: "#0E0E0E")
        layer.cornerRadius = 24

//        let lights = IconToggleView(systemIcon: "lightbulb", initialOn: true)
//        let audio  = IconToggleView(systemIcon: "speaker.wave.2", initialOn: true)
//        let mic    = IconToggleView(systemIcon: "mic", initialOn: true)
//        let eye    = IconToggleView(systemIcon: "eye.slash", initialOn: false)
        
        lights.addTarget(self, action: #selector(lightsTapped), for: .touchUpInside)
        audio.addTarget(self, action: #selector(audioTapped), for: .touchUpInside)
        mic.addTarget(self, action: #selector(micTapped), for: .touchUpInside)
        eye.addTarget(self, action: #selector(privacyTapped), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            UIView(), // spacer top
            lights,
            audio,
            mic,
            eye,
            UIView()  // spacer bottom
        ])

        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 100
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)

        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: 88),

            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor),
            stack.centerXAnchor.constraint(equalTo: centerXAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

protocol IconBarViewDelegate: AnyObject {
    func iconBarView(_ iconBarView: IconBarView, didSelect: SidebarSection, isOn: Bool)
}
