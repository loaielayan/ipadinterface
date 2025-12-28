//
//  ViewController.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class ViewController: UIViewController {

    lazy var sidebar = SidebarView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(hex: "#2B2B2B")
        setupUI()
    }

    private func setupUI() {

        let iconBar = IconBarView()
        //let sidebar = SidebarView()
        let content = ContentView()
        iconBar.delegate = self

        iconBar.translatesAutoresizingMaskIntoConstraints = false
        sidebar.translatesAutoresizingMaskIntoConstraints = false
        content.translatesAutoresizingMaskIntoConstraints = false
        
    
        let backgroundImage = UIImageView()
        backgroundImage.image = UIImage(named: "background")
        backgroundImage.contentMode = .scaleAspectFill
        backgroundImage.translatesAutoresizingMaskIntoConstraints = false
        backgroundImage.clipsToBounds = true

        view.insertSubview(backgroundImage, at: 0)

        NSLayoutConstraint.activate([
            backgroundImage.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImage.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backgroundImage.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImage.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        view.addSubview(iconBar)
        view.addSubview(sidebar)
        view.addSubview(content)

        NSLayoutConstraint.activate([
            
            

            // Icon bar
            iconBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            iconBar.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            iconBar.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -16),

            // Sidebar
            sidebar.leadingAnchor.constraint(equalTo: iconBar.trailingAnchor, constant: 12),
            sidebar.topAnchor.constraint(equalTo: view.topAnchor),
            sidebar.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            sidebar.widthAnchor.constraint(equalToConstant: 260),

            // Content
            content.leadingAnchor.constraint(equalTo: sidebar.trailingAnchor, constant: 16),
            content.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            content.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            content.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -16)
        ])
    }
}

extension UIColor {
    convenience init(hex: String) {
        let hex = hex.replacingOccurrences(of: "#", with: "")
        let scanner = Scanner(string: hex)
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        self.init(
            red: CGFloat((rgb >> 16) & 0xff) / 255,
            green: CGFloat((rgb >> 8) & 0xff) / 255,
            blue: CGFloat(rgb & 0xff) / 255,
            alpha: 1
        )
    }
}

extension ViewController: UIPopoverPresentationControllerDelegate {
    func adaptivePresentationStyle(for controller: UIPresentationController) -> UIModalPresentationStyle {
        return .none
    }
}

enum SidebarSection {
    case lights
    case audio
    case mic
    case privacy

    var title: String {
        switch self {
        case .lights: return "Lights"
        case .audio: return "Audio"
        case .mic: return "Microphone"
        case .privacy: return "Privacy Glass"
        }
    }
}

extension ViewController : IconBarViewDelegate {
    func iconBarView(_ iconBarView: IconBarView, didSelect: SidebarSection, isOn: Bool) {
        sidebar.updateSectionTitle(didSelect.title, isOn: isOn, section: didSelect)
    }
    
    
}
