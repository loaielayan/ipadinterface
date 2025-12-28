//
//  VideoWallView.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

final class VideoWallView: UIView {

    // MARK: - UI

    private let containerView: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(white: 0.06, alpha: 1.0)
        v.layer.cornerRadius = 18
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor(white: 1.0, alpha: 0.08).cgColor
        v.clipsToBounds = true
        return v
    }()

    private let topBarView: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(white: 0.30, alpha: 0.40)
        v.layer.cornerRadius = 18
        v.clipsToBounds = true
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor(white: 1.0, alpha: 0.10).cgColor
        return v
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = "Video Wall"
        l.textColor = .white
        l.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        l.textAlignment = .center
        return l
    }()

    private let powerButton: UIButton = {
        let b = UIButton(type: .system)
        b.backgroundColor = UIColor(red: 0.19, green: 0.80, blue: 0.35, alpha: 1.0) // green
        b.tintColor = .white
        b.layer.cornerRadius = 14
        b.clipsToBounds = true

        let config = UIImage.SymbolConfiguration(pointSize: 14, weight: .bold)
        let powerImage = UIImage(systemName: "power", withConfiguration: config)
        b.setImage(powerImage, for: .normal)

        // مساحة داخلية مثل اللي بالصورة
        b.contentEdgeInsets = UIEdgeInsets(top: 6, left: 10, bottom: 6, right: 10)

        return b
    }()

    // optional center icon + text (like image)
    private let centerIcon: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "display")
        iv.tintColor = UIColor(white: 1.0, alpha: 0.25)
        iv.contentMode = .scaleAspectFit
        return iv
    }()

    private let hintLabel: UILabel = {
        let l = UILabel()
        l.text = "Drag the source here to view it on this 4screen"
        l.textColor = UIColor(white: 1.0, alpha: 0.22)
        l.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        l.textAlignment = .center
        l.numberOfLines = 2
        return l
    }()

    // MARK: - Public callbacks
    var onPowerTapped: ((Bool) -> Void)?

    private var isPowerOn: Bool = true {
        didSet { updatePowerUI() }
    }

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
        updatePowerUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
        setupConstraints()
        updatePowerUI()
    }

    // MARK: - Setup

    private func setupUI() {
        backgroundColor = .clear

        addSubview(containerView)
        containerView.addSubview(topBarView)

        topBarView.addSubview(titleLabel)
        topBarView.addSubview(powerButton)

        containerView.addSubview(centerIcon)
        containerView.addSubview(hintLabel)

        powerButton.addTarget(self, action: #selector(powerTapped), for: .touchUpInside)
    }

    private func setupConstraints() {
        containerView.translatesAutoresizingMaskIntoConstraints = false
        topBarView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        powerButton.translatesAutoresizingMaskIntoConstraints = false
        centerIcon.translatesAutoresizingMaskIntoConstraints = false
        hintLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            // container fills self
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),

            // top bar centered and wide like pill
            topBarView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 14),
            topBarView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            topBarView.widthAnchor.constraint(equalTo: containerView.widthAnchor, multiplier: 0.78),
            topBarView.heightAnchor.constraint(equalToConstant: 36),

            // power button on right
            powerButton.trailingAnchor.constraint(equalTo: topBarView.trailingAnchor, constant: -8),
            powerButton.centerYAnchor.constraint(equalTo: topBarView.centerYAnchor),
            powerButton.heightAnchor.constraint(equalToConstant: 28),
            powerButton.widthAnchor.constraint(greaterThanOrEqualToConstant: 28),

            // title centered
            titleLabel.centerXAnchor.constraint(equalTo: topBarView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: topBarView.centerYAnchor),
            titleLabel.leadingAnchor.constraint(greaterThanOrEqualTo: topBarView.leadingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: powerButton.leadingAnchor, constant: -8),

            // center icon
            centerIcon.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            centerIcon.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: -20),
            centerIcon.widthAnchor.constraint(equalToConstant: 65),
            centerIcon.heightAnchor.constraint(equalToConstant: 65),

            // hint label under icon
            hintLabel.topAnchor.constraint(equalTo: centerIcon.bottomAnchor, constant: 12),
            hintLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 24),
            hintLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -24)
        ])
    }

    // MARK: - Actions

    @objc private func powerTapped() {
        isPowerOn.toggle()
        onPowerTapped?(isPowerOn)
    }

    // MARK: - UI State

    private func updatePowerUI() {
        if isPowerOn {
            powerButton.backgroundColor = UIColor(red: 0.19, green: 0.80, blue: 0.35, alpha: 1.0)
            powerButton.alpha = 1.0
        } else {
            powerButton.backgroundColor = UIColor(white: 0.40, alpha: 0.6)
            powerButton.alpha = 0.85
        }
    }

    // MARK: - Public API
    func setTitle(_ text: String) {
        titleLabel.text = text
    }

    func setPower(isOn: Bool) {
        isPowerOn = isOn
    }
}
