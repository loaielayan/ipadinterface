//
//  SideBarView.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class SidebarView: UIView {
    
    lazy var lights = LightCard()
    lazy var audio = AudioCard()
    lazy var mic = MicrophoneCard()
    lazy var privacy = PrivacyCard()

    override init(frame: CGRect) {
        super.init(frame: frame)

        backgroundColor = UIColor(hex: "#1C1C1C")
        layer.cornerRadius = 24
        
        // Color dots
        let dotsStack = UIStackView(arrangedSubviews: [
            dot(.clear), dot(.yellow) , dot(.red) , dot(.blue) , dot(.green), dot(.clear)
        ])
        dotsStack.axis = .horizontal
        dotsStack.spacing = 20
        dotsStack.alignment = .center
        dotsStack.distribution = .equalCentering
        dotsStack.translatesAutoresizingMaskIntoConstraints = false
        
        dotsStack.setContentHuggingPriority(.required, for: .horizontal)
        dotsStack.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        let dotsContainer = UIView()
        dotsContainer.translatesAutoresizingMaskIntoConstraints = false
        dotsContainer.addSubview(dotsStack)

        NSLayoutConstraint.activate([
            dotsStack.leadingAnchor.constraint(equalTo: dotsContainer.leadingAnchor),
            dotsStack.topAnchor.constraint(equalTo: dotsContainer.topAnchor),
            dotsStack.bottomAnchor.constraint(equalTo: dotsContainer.bottomAnchor),
            dotsStack.trailingAnchor.constraint(equalTo: dotsContainer.trailingAnchor),
            dotsContainer.heightAnchor.constraint(equalToConstant: 16)
        ])
        
        // Color dots
//        let dots = UIView()
//        dots.translatesAutoresizingMaskIntoConstraints = false
//        let yellow = dot(.yellow)
//        let red = dot(.red)
//        let blue = dot(.blue)
//        let green = dot(.green)
//        dots.addSubview(yellow)
//        dots.addSubview(red)
//        dots.addSubview(blue)
//        dots.addSubview(green)
//        NSLayoutConstraint.activate([
//            yellow.leadingAnchor.constraint(equalTo: dots.leadingAnchor),
//            yellow.centerYAnchor.constraint(equalTo: dots.centerYAnchor),
//
//            red.leadingAnchor.constraint(equalTo: yellow.trailingAnchor, constant: 12),
//            red.centerYAnchor.constraint(equalTo: yellow.centerYAnchor),
//
//            blue.leadingAnchor.constraint(equalTo: red.trailingAnchor, constant: 12),
//            blue.centerYAnchor.constraint(equalTo: yellow.centerYAnchor),
//
//            green.leadingAnchor.constraint(equalTo: blue.trailingAnchor, constant: 12),
//            green.centerYAnchor.constraint(equalTo: yellow.centerYAnchor),
//
//            green.trailingAnchor.constraint(equalTo: dots.trailingAnchor),
//            dots.heightAnchor.constraint(equalToConstant: 16)
//        ])
        
//        let dropdown = UIButton(type: .system)
//        dropdown.setTitle("No Active Window  ▾", for: .normal)
//        dropdown.setTitleColor(.lightGray, for: .normal)
//        dropdown.contentHorizontalAlignment = .left
//        dropdown.backgroundColor = UIColor(hex: "#1A1A1A")
//        dropdown.layer.cornerRadius = 8
//        dropdown.layer.borderColor = UIColor.gray.cgColor
//        dropdown.layer.borderWidth = 0.5
//        dropdown.heightAnchor.constraint(equalToConstant: 36).isActive = true
        
        let dropdown = ActiveWindowDropdownView()
        dropdown.items = ["no active window", "Laptop", "Apple tv", "Click share"]
        dropdown.onItemSelected = { selected in
            print("selected", selected)
        }
        

        let stack = UIStackView(arrangedSubviews: [
            lights,
            dotsContainer,
            Slider(),
            audio,
            Slider(),
            dropdown,
            mic,
            privacy
        ])

        stack.axis = .vertical
        stack.spacing = 25
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }
    
    private func dot(_ color: UIColor) -> UIView {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        v.backgroundColor = color
        let size : CGFloat = 16
        NSLayoutConstraint.activate([v.widthAnchor.constraint(equalToConstant: size),
                                     v.heightAnchor.constraint(equalToConstant: size)])
        v.layer.cornerRadius = size / 2
        v.setContentHuggingPriority(.required, for: .horizontal)
        v.setContentCompressionResistancePriority(.required, for: .horizontal)
        //v.widthAnchor.constraint(equalToConstant: 16).isActive = true
        //v.heightAnchor.constraint(equalToConstant: 16).isActive = true
        return v
    }
    private func spacer() -> UIView {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([v.widthAnchor.constraint(equalToConstant: 12)])
        return v
    }
    
     func updateSectionTitle(_ title: String, isOn: Bool, section: SidebarSection) {
        switch section {
        case .lights:
            if isOn{
                lights.label.text = "100% Green"
            }else{
                lights.label.text = "OFF"
            }
        case .audio:
            if isOn{
                audio.label.text = "100%"
            }else {
                audio.label.text = "OFF"
            }
        case .mic:
            if isOn{
                mic.label.text = "ON"
            }else{
                mic.label.text = "OFF"
            }
        case .privacy:
            if isOn{
                privacy.label.text = "ON"
            }else{
                privacy.label.text = "OFF"
            }
        default:
            break
        }
    }
    
    private func makeLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text = text
        l.textColor = .white
        l.numberOfLines = 2
        l.font = .systemFont(ofSize: 14, weight: .medium)
        return l
    }
}

