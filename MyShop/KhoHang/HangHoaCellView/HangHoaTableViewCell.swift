//
//  HangHoaTableViewCell.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/12.
//

import UIKit

class HangHoaTableViewCell: UITableViewCell {
    @IBOutlet weak var tenSPLable: UILabel!
    @IBOutlet weak var soLuongLable: UILabel!
    @IBOutlet weak var noteLabel: UILabel!
    @IBOutlet weak var giaNhapLable: UILabel!
    @IBOutlet weak var giaBanLable: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    func bindData(product: Product) {
        self.tenSPLable.text = product.productName
        self.soLuongLable.text = "\(product.inventory ?? "") \(product.unit ?? "")"
        self.noteLabel.text = product.description
        self.giaNhapLable.text = product.importPrice?.formatToVietnameseCurrency() ?? "0"
        self.giaBanLable.text = product.salePrice?.formatToVietnameseCurrency() ?? "0"
    }
}
