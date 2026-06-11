import UIKit

class ProfileViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "我的"
        view.backgroundColor = .white
        setupUI()
    }

    private func setupUI() {
        let profileView = UIView()
        profileView.translatesAutoresizingMaskIntoConstraints = false
        profileView.backgroundColor = .systemBlue
        view.addSubview(profileView)

        let avatarView = UIView()
        avatarView.translatesAutoresizingMaskIntoConstraints = false
        avatarView.backgroundColor = .white
        avatarView.layer.cornerRadius = 40
        profileView.addSubview(avatarView)

        let avatarIcon = UIImageView(image: UIImage(systemName: "person.fill"))
        avatarIcon.translatesAutoresizingMaskIntoConstraints = false
        avatarIcon.tintColor = .systemBlue
        avatarIcon.contentMode = .scaleAspectFit
        avatarView.addSubview(avatarIcon)

        let nameLabel = UILabel()
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.text = "用户名称"
        nameLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        nameLabel.textColor = .white
        profileView.addSubview(nameLabel)

        let idLabel = UILabel()
        idLabel.translatesAutoresizingMaskIntoConstraints = false
        idLabel.text = "ID: 123456"
        idLabel.font = .systemFont(ofSize: 14)
        idLabel.textColor = .white.withAlphaComponent(0.8)
        profileView.addSubview(idLabel)

        let menuItems = [
            ("设置", "gear"),
            ("帮助", "questionmark.circle"),
            ("关于", "info.circle")
        ]

        var previousView: UIView = profileView

        for (title, icon) in menuItems {
            let menuItem = createMenuItem(title: title, icon: icon)
            view.addSubview(menuItem)

            NSLayoutConstraint.activate([
                menuItem.topAnchor.constraint(equalTo: previousView.bottomAnchor, constant: 10),
                menuItem.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                menuItem.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                menuItem.heightAnchor.constraint(equalToConstant: 50)
            ])

            previousView = menuItem
        }

        NSLayoutConstraint.activate([
            profileView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            profileView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            profileView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            profileView.heightAnchor.constraint(equalToConstant: 200),

            avatarView.centerXAnchor.constraint(equalTo: profileView.centerXAnchor),
            avatarView.topAnchor.constraint(equalTo: profileView.topAnchor, constant: 30),
            avatarView.widthAnchor.constraint(equalToConstant: 80),
            avatarView.heightAnchor.constraint(equalToConstant: 80),

            avatarIcon.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            avatarIcon.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),
            avatarIcon.widthAnchor.constraint(equalToConstant: 40),
            avatarIcon.heightAnchor.constraint(equalToConstant: 40),

            nameLabel.centerXAnchor.constraint(equalTo: profileView.centerXAnchor),
            nameLabel.topAnchor.constraint(equalTo: avatarView.bottomAnchor, constant: 16),

            idLabel.centerXAnchor.constraint(equalTo: profileView.centerXAnchor),
            idLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8)
        ])
    }

    private func createMenuItem(title: String, icon: String) -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.tintColor = .systemBlue
        iconView.contentMode = .scaleAspectFit

        let titleLabel = UILabel()
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 16)
        titleLabel.textColor = .black

        let arrowIcon = UIImageView(image: UIImage(systemName: "chevron.right"))
        arrowIcon.translatesAutoresizingMaskIntoConstraints = false
        arrowIcon.tintColor = .gray

        view.addSubview(iconView)
        view.addSubview(titleLabel)
        view.addSubview(arrowIcon)

        NSLayoutConstraint.activate([
            iconView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            iconView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 24),
            iconView.heightAnchor.constraint(equalToConstant: 24),

            titleLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 16),
            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            arrowIcon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            arrowIcon.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        return view
    }
}