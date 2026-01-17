//
//  HangHoaModel.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/12.
//

import Foundation

struct Product {
    let id: String?
    let productName: String? // ten sp
    let inventory: String? // so luong
    let unit: String? // don vi
    let importPrice: String? // gia nhap
    let salePrice: String? // gia ban
    let description: String? // ghi chu
    let createdAt: String? // ngay dky
    
    // Convert to dictionary
    func toDictionary() -> [String: Any] {
        return [
            "id": id ?? "",
            "productName": productName ?? "",
            "inventory": inventory ?? "",
            "unit": unit ?? "",
            "importPrice": importPrice ?? "",
            "salePrice": salePrice ?? "",
            "description": description ?? "",
            "createdAt": createdAt ?? "01/01/2026"
        ]
    }
}
