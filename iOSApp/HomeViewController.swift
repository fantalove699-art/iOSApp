import UIKit

class HomeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "首页"
        view.backgroundColor = .white
        setupUI()
    }

    private func setupUI() {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        let contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        let infoCard = createCard(title: "查看信息", description: "点击查看详细信息", icon: "info.circle", action: showInfo)
        let webCard = createCard(title: "访问百度", description: "点击打开百度网页", icon: "globe", action: openBaidu)

        contentView.addSubview(infoCard)
        contentView.addSubview(webCard)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            infoCard.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            infoCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            infoCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            infoCard.heightAnchor.constraint(equalToConstant: 150),

            webCard.topAnchor.constraint(equalTo: infoCard.bottomAnchor, constant: 20),
            webCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            webCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            webCard.heightAnchor.constraint(equalToConstant: 150),
            webCard.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }

    private func createCard(title: String, description: String, icon: String, action: @escaping () -> Void) -> UIView {
        let card = UIView()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.backgroundColor = .white
        card.layer.cornerRadius = 16
        card.layer.shadowColor = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.1
        card.layer.shadowOffset = CGSize(width: 0, height: 4)
        card.layer.shadowRadius = 8

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(cardTapped(_:)))
        tapGesture.numberOfTapsRequired = 1
        card.addGestureRecognizer(tapGesture)
        card.tag = action.hashValue
        objc_setAssociatedObject(card, &actionKey, action, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.tintColor = .systemBlue
        iconView.contentMode = .scaleAspectFit

        let titleLabel = UILabel()
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 18, weight: .semibold)
        titleLabel.textColor = .black

        let descLabel = UILabel()
        descLabel.translatesAutoresizingMaskIntoConstraints = false
        descLabel.text = description
        descLabel.font = .systemFont(ofSize: 14)
        descLabel.textColor = .gray

        let arrowIcon = UIImageView(image: UIImage(systemName: "chevron.right"))
        arrowIcon.translatesAutoresizingMaskIntoConstraints = false
        arrowIcon.tintColor = .gray

        card.addSubview(iconView)
        card.addSubview(titleLabel)
        card.addSubview(descLabel)
        card.addSubview(arrowIcon)

        NSLayoutConstraint.activate([
            iconView.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            iconView.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 40),
            iconView.heightAnchor.constraint(equalToConstant: 40),

            titleLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 16),
            titleLabel.topAnchor.constraint(equalTo: card.topAnchor, constant: 30),

            descLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),

            arrowIcon.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20),
            arrowIcon.centerYAnchor.constraint(equalTo: card.centerYAnchor)
        ])

        return card
    }

    @objc private func cardTapped(_ sender: UITapGestureRecognizer) {
        guard let card = sender.view,
              let action = objc_getAssociatedObject(card, &actionKey) as? () -> Void else { return }
        action()
    }

    private func showInfo() {
        let infoManager = InfoManager.sharedInstance()
        let appName = infoManager.getAppName() ?? "未知"
        let version = infoManager.getAppVersion() ?? "未知"
        let buildNumber = infoManager.getBuildNumber() ?? "未知"
        let bundleId = infoManager.getBundleIdentifier() ?? "未知"
        
        let message = """
        应用名称: \(appName)
        版本号: \(version)
        Build号: \(buildNumber)
        Bundle ID: \(bundleId)
        
        功能：
        • 底部TabBar导航
        • 首页两个功能卡片
        • 我的页面
        """
        let alert = UIAlertController(title: "应用信息", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }

    private func openBaidu() {
        let webVC = WebViewController()
        navigationController?.pushViewController(webVC, animated: true)
    }
}

private var actionKey: UInt8 = 0