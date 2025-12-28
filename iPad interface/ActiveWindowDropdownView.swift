//
//  ActiveWindowDropdownView.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/27/25.
//

import UIKit

final class ActiveWindowDropdownView: UIControl {

    // MARK: - Public
    var items: [String] = ["No Active Window", "Window 1", "Window 2", "Window 3"] {
        didSet { tableVC.items = items }
    }

    var selectedItem: String? {
        didSet { titleLabel.text = selectedItem ?? "No Active Window" }
    }

    /// يرجع العنصر المختار
    var onItemSelected: ((String) -> Void)?

    // MARK: - UI
    private let container: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(hex: "#1A1A1A")
        v.layer.cornerRadius = 8
        v.layer.borderWidth = 0.7
        v.layer.borderColor = UIColor(white: 1.0, alpha: 0.18).cgColor
        v.clipsToBounds = true
        return v
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = "No Active Window"
        l.textColor = UIColor(white: 1.0, alpha: 0.65)
        l.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        l.textAlignment = .left
        return l
    }()

    private let arrowLabel: UILabel = {
        let l = UILabel()
        l.text = "▾"
        l.textColor = UIColor(white: 1.0, alpha: 0.55)
        l.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        l.textAlignment = .right
        return l
    }()

    // Popover Table
    private let tableVC = DropdownTableVC()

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
        addSubview(container)

        container.addSubview(titleLabel)
        container.addSubview(arrowLabel)

        // Fix interaction
        isUserInteractionEnabled = true

        // Prevent stretching
        setContentHuggingPriority(.required, for: .vertical)
        setContentCompressionResistancePriority(.required, for: .vertical)

        // Table VC config
        tableVC.items = items
        tableVC.onSelected = { [weak self] value in
            self?.selectedItem = value
            self?.onItemSelected?(value)
        }
    }

    private func setupConstraints() {
        container.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        arrowLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: leadingAnchor),
            container.trailingAnchor.constraint(equalTo: trailingAnchor),
            container.topAnchor.constraint(equalTo: topAnchor),
            container.bottomAnchor.constraint(equalTo: bottomAnchor),
            container.heightAnchor.constraint(equalToConstant: 36),

            titleLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 12),
            titleLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: arrowLabel.leadingAnchor, constant: -8),

            arrowLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -12),
            arrowLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            arrowLabel.widthAnchor.constraint(equalToConstant: 16)
        ])
    }

    private func setupActions() {
        container.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(openDropdown))
        container.addGestureRecognizer(tap)
        //addTarget(self, action: #selector(openDropdown), for: .touchUpInside)
    }

    // MARK: - Dropdown
    @objc private func openDropdown() {
   
        guard let vc = parentViewController else { return }

        let listVC = tableVC
        listVC.modalPresentationStyle = .popover

        // ✅ حجم ثابت
        let fixedWidth: CGFloat = bounds.width
        let fixedHeight: CGFloat = min(CGFloat(items.count) * 44, 220)
        listVC.preferredContentSize = CGSize(width: fixedWidth, height: fixedHeight)

        guard let pop = listVC.popoverPresentationController else { return }

        // ✅✅ مهم جدًا: خلي الـ sourceView = superview (مش self)
        // هذا يمنع مشكلة التغطية لأن النظام بيحسب الإحداثيات صح
        pop.sourceView = self.superview

        // ✅ sourceRect محسوب بالنسبة للـ superview (بدقة)
        let rectInSuperview = self.superview?.convert(self.frame, from: self.superview) ?? self.frame

        pop.sourceRect = CGRect(
            x: rectInSuperview.midX,
            y: rectInSuperview.maxY,
            width: 1,
            height: 1
        )

        // ✅ هذا بيجبر القائمة تكون تحت الزر (مستحيل تغطيه)
        pop.permittedArrowDirections = [.up]

        // ✅ ألوان
        pop.backgroundColor = UIColor(hex: "#1A1A1A")

        // ✅ delegate (لازم الـ VC يطبق adaptivePresentationStyle = .none)
        pop.delegate = vc as? UIPopoverPresentationControllerDelegate

        vc.present(listVC, animated: true)
    }
}

// MARK: - Dropdown Table VC

final class DropdownTableVC: UITableViewController {

    var items: [String] = []
    var onSelected: ((String) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.layer.cornerRadius = 10
        view.clipsToBounds = true

        tableView.backgroundColor = UIColor(hex: "#1A1A1A")
        tableView.separatorColor = UIColor(white: 1.0, alpha: 0.08)
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.rowHeight = 44
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.backgroundColor = .clear
        cell.textLabel?.text = items[indexPath.row]
        cell.textLabel?.textColor = UIColor(white: 1.0, alpha: 0.85)
        cell.textLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        cell.selectionStyle = .none
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let value = items[indexPath.row]
        onSelected?(value)
        dismiss(animated: true)
    }
}

// MARK: - UIView Helpers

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

