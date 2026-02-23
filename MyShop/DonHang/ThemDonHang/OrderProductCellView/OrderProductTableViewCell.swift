//
//  OrderProductTableViewCell.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/13.
//

import UIKit

class OrderProductTableViewCell: UITableViewCell {
    
    @IBOutlet weak var numberLabel: UILabel!
    @IBOutlet weak var tenHangLabel: UILabel!
    @IBOutlet weak var tongTienLabel: UILabel!
    @IBOutlet weak var donGiaLabel: UILabel!
    @IBOutlet weak var donViLabel: UILabel!
    @IBOutlet weak var soLuongLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func fillData(order: OrderHangHoa, index: Int) {
        self.numberLabel.text = "\(index + 1)"
        self.tenHangLabel.text = order.tenHangHoa
        self.soLuongLabel.text = order.soLuong
        self.donViLabel.text = order.donVi
        self.donGiaLabel.text = order.donGia
        self.tongTienLabel.text = order.thanhTien
    }
}
