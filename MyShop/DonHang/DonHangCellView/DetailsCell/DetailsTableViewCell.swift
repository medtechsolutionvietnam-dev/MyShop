//
//  DetailsTableViewCell.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/24.
//

import UIKit

class DetailsTableViewCell: UITableViewCell {
    @IBOutlet weak var productLabel: UILabel!
    @IBOutlet weak var quantityLabel: UILabel!
    @IBOutlet weak var moneyLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

    func fillData(sanPham: OrderHangHoa) {
        self.productLabel.text = sanPham.tenHangHoa
        self.quantityLabel.text = (sanPham.soLuong ?? "") + " " + (sanPham.donVi ?? "")
        self.moneyLabel.text = sanPham.thanhTien
    }

}
