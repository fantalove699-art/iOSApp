import UIKit

class TabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBar()
    }

    private func setupTabBar() {
        let homeVC = HomeViewController()
        homeVC.tabBarItem = UITabBarItem(
            title: "首页",
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )
        let homeNav = UINavigationController(rootViewController: homeVC)

        let profileVC = ProfileViewController()
        profileVC.tabBarItem = UITabBarItem(
            title: "我的",
            image: UIImage(systemName: "person"),
            selectedImage: UIImage(systemName: "person.fill")
        )
        let profileNav = UINavigationController(rootViewController: profileVC)

        viewControllers = [homeNav, profileNav]
        tabBar.tintColor = .systemBlue
        tabBar.unselectedItemTintColor = .gray
    }
}