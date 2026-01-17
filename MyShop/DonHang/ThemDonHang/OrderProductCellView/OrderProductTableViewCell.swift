//
//  OrderProductTableViewCell.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/13.
//

import UIKit

class OrderProductTableViewCell: UITableViewCell {
    
    @IBOutlet weak var productNameTF: UITextField!
    @IBOutlet weak var inventoryTF: UITextField!
    @IBOutlet weak var unitTF: UITextField!
    @IBOutlet weak var priceTF: UILabel!
    @IBOutlet weak var totalTF: UITextField!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
}
