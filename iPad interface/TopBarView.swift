//
//  TopBarView.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

final class TopBarView: UIView {

    // MARK: - Public

    /// Scenes list items
    var scenes: [String] = [
        "Meeting",
        "Presentation",
        "Movie Mode",
        "All Off",
        "Welcome"
    ]

    /// Callback when user selects a scene
    var onSceneSelected: ((String) -> Void)?

    /// Callback when mic tapped
    var onMicTapped: (() -> Void)?

    // MARK: - UI

    private let scenesCard: UIControl = {
        let v = UIControl()
        v.backgroundColor = UIColor(white: 0.12, alpha: 1.0)
        v.layer.cornerRadius = 14
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor(white: 1.0, alpha: 0.12).cgColor
        v.clipsToBounds = true
        return v
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = "Scenes"
        l.textColor = .white
        l.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        return l
    }()

    private let subtitleLabel: UILabel = {
        let l = UILabel()
        l.text = "Save/Recall a Scene"
        l.textColor = UIColor(white: 1.0, alpha: 0.55)
        l.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        return l
    }()

    private let menuIcon: UIImageView = {
        let iv = UIImageView()
        iv.tintColor = UIColor(white: 1.0, alpha: 0.85)
        let config = UIImage.SymbolConfiguration(pointSize: 16, weight: .semibold)
        iv.image = UIImage(systemName: "line.horizontal.3", withConfiguration: config)
        return iv
    }()

    private let micContainer: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(white: 0.10, alpha: 1.0)
        v.layer.cornerRadius = 22
        v.layer.borderWidth = 2
        v.layer.borderColor = UIColor(red: 0.19, green: 0.80, blue: 0.35, alpha: 1.0).cgColor
        v.clipsToBounds = true
        return v
    }()

    private let micIcon: UIImageView = {
        let iv = UIImageView()
        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .semibold)
        iv.image = UIImage(systemName: "mic.fill", withConfiguration: config)
        iv.tintColor = UIColor(red: 0.19, green: 0.80, blue: 0.35, alpha: 1.0)
        return iv
    }()

    /// Width مثل الصورة
    private let cardWidth: CGFloat = 220

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
        setupActions()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
        setupConstraints()
        setupActions()
    }

    // MARK: - Setup

    private func setupUI() {
        backgroundColor = .clear

        //addSubview(UIView())
        addSubview(scenesCard)
        addSubview(micContainer)

        scenesCard.addSubview(titleLabel)
        scenesCard.addSubview(subtitleLabel)
        scenesCard.addSubview(menuIcon)

        micContainer.addSubview(micIcon)

        // Glow on mic
        micContainer.layer.shadowColor = UIColor(red: 0.19, green: 0.80, blue: 0.35, alpha: 1.0).cgColor
        micContainer.layer.shadowOpacity = 0.35
        micContainer.layer.shadowRadius = 6
        micContainer.layer.shadowOffset = .zero
        micContainer.clipsToBounds = false

        // Prevent stretching (critical)
        setContentHuggingPriority(.required, for: .horizontal)
        setContentCompressionResistancePriority(.required, for: .horizontal)
    }

    private func setupConstraints() {
        scenesCard.translatesAutoresizingMaskIntoConstraints = false
        micContainer.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        menuIcon.translatesAutoresizingMaskIntoConstraints = false
        micIcon.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            // Scenes card
            //scenesCard.leadingAnchor.constraint(equalTo: leadingAnchor),
            scenesCard.topAnchor.constraint(equalTo: topAnchor),
            scenesCard.bottomAnchor.constraint(equalTo: bottomAnchor),
            scenesCard.heightAnchor.constraint(equalToConstant: 52),
            scenesCard.widthAnchor.constraint(equalToConstant: cardWidth),

            // Menu icon
            menuIcon.trailingAnchor.constraint(equalTo: scenesCard.trailingAnchor, constant: -12),
            menuIcon.centerYAnchor.constraint(equalTo: scenesCard.centerYAnchor),
            menuIcon.widthAnchor.constraint(equalToConstant: 18),
            menuIcon.heightAnchor.constraint(equalToConstant: 18),

            // Title
            titleLabel.leadingAnchor.constraint(equalTo: scenesCard.leadingAnchor, constant: 14),
            titleLabel.topAnchor.constraint(equalTo: scenesCard.topAnchor, constant: 10),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: menuIcon.leadingAnchor, constant: -8),

            // Subtitle
            subtitleLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 2),
            subtitleLabel.trailingAnchor.constraint(lessThanOrEqualTo: menuIcon.leadingAnchor, constant: -8),

            // Mic container
            micContainer.leadingAnchor.constraint(equalTo: scenesCard.trailingAnchor, constant: 12),
            micContainer.centerYAnchor.constraint(equalTo: scenesCard.centerYAnchor),
            micContainer.trailingAnchor.constraint(equalTo: trailingAnchor),
            micContainer.widthAnchor.constraint(equalToConstant: 44),
            micContainer.heightAnchor.constraint(equalToConstant: 44),

            // Mic icon
            micIcon.centerXAnchor.constraint(equalTo: micContainer.centerXAnchor),
            micIcon.centerYAnchor.constraint(equalTo: micContainer.centerYAnchor)
        ])
    }

    private func setupActions() {
        scenesCard.addTarget(self, action: #selector(scenesTapped), for: .touchUpInside)

        let micTap = UITapGestureRecognizer(target: self, action: #selector(micTapped))
        micContainer.addGestureRecognizer(micTap)
        micContainer.isUserInteractionEnabled = true
    }

    // MARK: - Actions

    @objc private func scenesTapped() {
        // لازم نطلب من الـ VC يفتح القائمة
        guard let vc = parentViewController else { return }
        showScenesMenu(from: vc)
    }

    @objc private func micTapped() {
        onMicTapped?()
    }

    // MARK: - Popover Menu

    /// Call this from ViewController if you want manual control
    func showScenesMenu(from viewController: UIViewController) {
        let listVC = ScenesListViewController()
        listVC.modalPresentationStyle = .popover
        listVC.scenes = scenes

        listVC.onSceneSelected = { [weak self] scene in
            self?.onSceneSelected?(scene)
        }

        // ✅✅✅ حجم ثابت (مثل الصورة الأصلية)
        let fixedWidth: CGFloat = 260
        let fixedHeight: CGFloat = 210
        listVC.preferredContentSize = CGSize(width: fixedWidth, height: fixedHeight)

        guard let pop = listVC.popoverPresentationController else { return }

        pop.sourceView = scenesCard
        pop.sourceRect = CGRect(
            x: scenesCard.bounds.midX,
            y: scenesCard.bounds.maxY,
            width: 1,
            height: 1
        )

        // ✅ مثل dropdown بدون تمدد
        pop.permittedArrowDirections = [] // بدون سهم (مثل الصورة)
        pop.backgroundColor = UIColor(white: 0.12, alpha: 1.0)

        // ✅ أهم 3 أسطر لتثبيت الحجم ومنع التمدد
        pop.canOverlapSourceViewRect = true
        pop.popoverLayoutMargins = .zero
        pop.delegate = viewController as? UIPopoverPresentationControllerDelegate

        viewController.present(listVC, animated: true)
    }
}

// MARK: - Scenes List Controller (Popover)

final class ScenesListViewController: UITableViewController {

    var scenes: [String] = []
    var onSceneSelected: ((String) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.layer.cornerRadius = 14
        view.clipsToBounds = true

        tableView.backgroundColor = UIColor(white: 0.12, alpha: 1.0)
        tableView.separatorColor = UIColor(white: 1.0, alpha: 0.10)
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.rowHeight = 44
        
        tableView.isScrollEnabled = true
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return scenes.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.backgroundColor = .clear
        cell.textLabel?.textColor = .white
        cell.textLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        cell.textLabel?.text = scenes[indexPath.row]
        cell.selectionStyle = .none
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selected = scenes[indexPath.row]
        onSceneSelected?(selected)
        dismiss(animated: true)
    }
}

// MARK: - UIView -> Parent ViewController Helper

private extension UIView {
    var parentViewController: UIViewController? {
        var responder: UIResponder? = self
        while responder != nil {
            responder = responder?.next
            if let vc = responder as? UIViewController { return vc }
        }
        return nil
    }
}


