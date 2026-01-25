//
//  ThemHangViewController.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/12.
//

import UIKit

class ThemHangViewController: UIViewController {
    
    @IBOutlet weak var tenSPTF: UITextField!
    @IBOutlet weak var soLuongTF: UITextField!
    @IBOutlet weak var giaNhapTF: UITextField!
    @IBOutlet weak var donViTF: UITextField!
    @IBOutlet weak var giaBanTF: UITextField!
    @IBOutlet weak var noteTF: UITextField!
    
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        // Thiết lập giao diện
        noteTF.layer.borderWidth = 1
        noteTF.layer.borderColor = UIColor.lightGray.cgColor
        noteTF.layer.cornerRadius = 5
        
        self.donViTF.text = "kg"
    }
    
    @IBAction func addSPBtnDidTap(_ sender: UIButton) {
        guard let productName = tenSPTF.text, !productName.isEmpty else {
            self.showAlert(title: "Cảnh báo", message: "Vui lòng nhập tên sản phẩm")
            return
        }
        
        guard let inventory = soLuongTF.text, !inventory.isEmpty else {
            self.showAlert(title: "Cảnh báo", message: "Vui lòng nhập số lượng")
            return
        }
        
        guard let unit = donViTF.text, !unit.isEmpty else {
            self.showAlert(title: "Cảnh báo", message: "Vui lòng nhập đơn vị")
            return
        }
        
        guard let importPrice = giaNhapTF.text, !importPrice.isEmpty else {
            self.showAlert(title: "Cảnh báo", message: "Vui lòng nhập giá mua")
            return
        }
        
        guard let salePrice = giaBanTF.text, !salePrice.isEmpty else {
            self.showAlert(title: "Cảnh báo", message: "Vui lòng nhập giá bán")
            return
        }
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy"
        dateFormatter.locale = Locale(identifier: "vi_VN")
        // Hiển thị ngày hôm nay
        let createdAt = dateFormatter.string(from: Date())
        
        // Tạo product object
        let product = Product(
            id: UUID().uuidString, // hoặc để empty để tạo auto ID
            productName: productName,
            inventory: inventory,
            unit: unit,
            importPrice: importPrice,
            salePrice: salePrice,
            description: noteTF.text,
            createdAt: createdAt
        )
        
        // Hiển thị loading
        showLoading()
        
        // Lưu lên Firebase
        HangHoaDBManager.shared.saveProduct(product) { [weak self] error in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.hideLoading()
                
                if let error = error {
                    self.showAlert(title: "Lỗi", message: error.localizedDescription)
                } else {
                    self.showAlert(title: "Thành công", message: "Đã lưu sản phẩm") {
                        // Quay lại màn hình trước hoặc reset form
                        self.resetForm()
                    }
                }
            }
        }
    }
    
    private func resetForm() {
        tenSPTF.text = ""
        soLuongTF.text = ""
        donViTF.text = "kg"
        giaNhapTF.text = ""
        giaBanTF.text = ""
        noteTF.text = ""
    }
    
    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        })
        present(alert, animated: true)
    }
    
    private func showLoading() {
        self.activityIndicator.startAnimating()
    }
    
    private func hideLoading() {
        self.activityIndicator.stopAnimating()
    }
}
