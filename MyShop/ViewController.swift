//
//  ViewController.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/11.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var khohangButton: UIButton!
    @IBOutlet weak var khachangButton: UIButton!
    @IBOutlet weak var donhangButton: UIButton!
    @IBOutlet weak var baocaoButton: UIButton!
    
    @IBOutlet weak var containerView: UIView!
    
    var buttons: [UIButton] = []
    var selectedIndex: Int = 0
    private var currentChildVC: UIViewController?
    
    // Các view controller
    private let khoHangVC = KhoHangListViewController(nibName: "KhoHangListViewController", bundle: nil)
    private let khachHangVC = KhachHangListViewController(nibName: "KhachHangListViewController", bundle: nil)
    private let donHangVC = DonHangListViewController(nibName: "DonHangListViewController", bundle: nil)
    private let baoCaoVC = BaoCaoViewController(nibName: "BaoCaoViewController", bundle: nil)
    
    private var childrenVC: [UIViewController] {
        return [khoHangVC, khachHangVC, donHangVC, baoCaoVC]
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        buttons = [khohangButton, khachangButton, donhangButton, baocaoButton]
        
        // Cấu hình từng button
        configureButton(khohangButton,
                        normalIcon: "shippingbox",
                        selectedIcon: "shippingbox.fill",
                        title: "Kho hàng")
        
        configureButton(khachangButton,
                        normalIcon: "person.2",
                        selectedIcon: "person.2.fill",
                        title: "Khách hàng")
        
        configureButton(donhangButton,
                        normalIcon: "cart",
                        selectedIcon: "cart.fill",
                        title: "Đơn hàng")
        
        configureButton(baocaoButton,
                        normalIcon: "exclamationmark.bubble",
                        selectedIcon: "exclamationmark.bubble.fill",
                        title: "Báo cáo")
        
        // Chọn button đầu tiên mặc định
        selectButton(at: 0)
        
        // Thêm action
        buttons.forEach { button in
            button.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
        }
    }
    
    private func configureButton(_ button: UIButton,
                                 normalIcon: String,
                                 selectedIcon: String,
                                 title: String) {
        // Cấu hình cơ bản
        var config = UIButton.Configuration.plain()
        
        // Đặt icon ở trên, text ở dưới
        config.imagePlacement = .top
        config.imagePadding = 4
        config.titleAlignment = .center
        
        // Đặt font cho title
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = UIFont.systemFont(ofSize: 12, weight: .medium)
            return outgoing
        }
        
        // Cấu hình cho trạng thái normal
        var normalConfig = config
        normalConfig.image = UIImage(systemName: normalIcon)?
            .withConfiguration(UIImage.SymbolConfiguration(pointSize: 20))
        normalConfig.title = title
        normalConfig.baseForegroundColor = .gray
        button.configuration = normalConfig
        
        // Cấu hình cho trạng thái selected
        var selectedConfig = config
        selectedConfig.image = UIImage(systemName: selectedIcon)?
            .withConfiguration(UIImage.SymbolConfiguration(pointSize: 20))
        selectedConfig.title = title
        selectedConfig.baseForegroundColor = .systemBlue
        button.configurationUpdateHandler = { [weak self] button in
            guard let self = self else { return }
            let isSelected = self.buttons.firstIndex(of: button) == self.selectedIndex
            var updatedConfig = isSelected ? selectedConfig : normalConfig
            updatedConfig.image = isSelected ?
            UIImage(systemName: selectedIcon)?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20)) :
            UIImage(systemName: normalIcon)?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20))
            updatedConfig.baseForegroundColor = isSelected ? .systemBlue : .gray
            button.configuration = updatedConfig
        }
    }
    
    @objc private func buttonTapped(_ sender: UIButton) {
        guard let index = buttons.firstIndex(of: sender) else { return }
        selectButton(at: index)
    }
    
    private func selectButton(at index: Int) {
        
        // Animation khi chuyển tab
        UIView.animate(withDuration: 0.2, delay: 0, options: .curveEaseInOut) {
            // Scale nhẹ khi tap
            self.buttons[index].transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        } completion: { _ in
            UIView.animate(withDuration: 0.2) {
                self.buttons[index].transform = .identity
            }
        }
        
        selectedIndex = index
        
        // Cập nhật UI với animation
        UIView.transition(with: view, duration: 0.3, options: .transitionCrossDissolve) {
            self.buttons.forEach { $0.setNeedsUpdateConfiguration() }
        }
        
        self.showViewController(at: index)
    }
    
    private func showViewController(at index: Int) {
        // Lấy view controller tương ứng
        let newVC = self.childrenVC[index]
        
        // Nếu đang hiển thị cùng view controller thì không làm gì
        if currentChildVC == newVC { return }
        
        // Animation chuyển đổi
        UIView.transition(with: containerView, duration: 0.3, options: .transitionCrossDissolve) {
            // Xóa view controller cũ
            if let currentVC = self.currentChildVC {
                currentVC.willMove(toParent: nil)
                currentVC.view.removeFromSuperview()
                currentVC.removeFromParent()
            }
            
            // Thêm view controller mới
            self.addChild(newVC)
            newVC.view.frame = self.containerView.bounds
            newVC.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            self.containerView.addSubview(newVC.view)
            newVC.didMove(toParent: self)
            
            self.currentChildVC = newVC
        }
    }
    // MARK: - Rotation Handling
    
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size, with: coordinator)
        
        coordinator.animate(alongsideTransition: { _ in
            // Cập nhật frame cho view controller hiện tại
            self.currentChildVC?.view.frame = self.containerView.bounds
        }, completion: nil)
    }
    
    // MARK: - Memory Management
    
    deinit {
        // Xóa tất cả child view controllers
        self.childrenVC.forEach { vc in
            vc.willMove(toParent: nil)
            vc.view.removeFromSuperview()
            vc.removeFromParent()
        }
    }
}
