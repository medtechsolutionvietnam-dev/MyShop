//
//  OrderDataManager.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/02/22.
//

import Foundation
class OrderDataManager {
    static let shared = OrderDataManager()
    private init() {}

    var products: [OrderHangHoa] = []

    func addProduct(_ product: OrderHangHoa) {
        products.append(product)
    }
}
