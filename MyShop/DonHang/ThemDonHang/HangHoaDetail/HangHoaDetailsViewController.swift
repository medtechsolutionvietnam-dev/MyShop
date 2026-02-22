//
//  HangHoaDetailsViewController.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/02/22.
//

import UIKit

protocol HangHoaDetailsDelegate: AnyObject {
    func didAddProduct() // Hàm này sẽ được gọi khi đăng ký thành công
}

class HangHoaDetailsViewController: UIViewController {
    @IBOutlet weak var tenHangTF: UITextField!
    @IBOutlet weak var thanhTienTF: UITextField!
    @IBOutlet weak var donGiaTF: UITextField!
    @IBOutlet weak var soLuongTF: UITextField!
    @IBOutlet weak var donViTF: UITextField!

    weak var delegate: HangHoaDetailsDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        self.donViTF.text = "Kg"
    }
    
    @IBAction func backBtnDidTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "Thông báo", message: "Bạn có muốn thoát không?", preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default, handler: { _ in
            self.dismiss(animated: true, completion: nil)
        })
        let cancelAction = UIAlertAction(title: "Hủy", style: .cancel, handler: nil)
        alert.addAction(cancelAction)
        alert.addAction(okAction)
        present(alert, animated: true, completion: nil)
    }

    @IBAction func registerBtnDidTapped(_ sender: UIButton) {
        self.makeData()

        // 5. Đóng popup
        self.dismiss(animated: true, completion: nil)
    }
    

    private func makeData() {
        self.checkValidData()

        let tenHang = tenHangTF.text ?? ""
        let soLuong = soLuongTF.text ?? ""
        let donVi = donViTF.text ?? ""
        let donGia = donGiaTF.text ?? ""
        let thanhTien = thanhTienTF.text ?? ""

        let oderHangHoa = OrderHangHoa(tenHangHoa: tenHang,
                                       soLuong: soLuong,
                                       donVi: donVi,
                                       donGia: donGia,
                                       thanhTien: thanhTien
        )
        OrderDataManager.shared.addProduct(oderHangHoa)
        delegate?.didAddProduct()
    }

    private func checkValidData() {
        if self.tenHangTF.text?.isEmpty == true {
            self.showMsg(msg: "Tên hàng không được để trống")
        }

        if self.soLuongTF.text?.isEmpty == true {
            self.showMsg(msg: "Số lượng không được để trống")
        }

        if self.donViTF.text?.isEmpty == true {
            self.showMsg(msg: "Đơn vị không được để trống")
        }

        if self.donGiaTF.text?.isEmpty == true {
            self.showMsg(msg: "Đơn giá không được để trống")
        }

        if self.thanhTienTF.text?.isEmpty == true {
            self.showMsg(msg: "Thành tiền không được để trống")
        }
    }

    private func clearData() {
        self.tenHangTF.text = ""
        self.soLuongTF.text = ""
        self.donViTF.text = ""
        self.donGiaTF.text = ""
        self.thanhTienTF.text = ""
    }

    private func showMsg(msg: String) {
        let alert = UIAlertController(title: "Thông báo", message: msg, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okAction)
        present(alert, animated: true, completion: nil)
    }
}
