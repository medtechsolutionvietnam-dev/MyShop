//
//  DonHangDetailsModel.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/02/23.
//

import Foundation
struct DonHangDetail {
    var id: String?
    let tenKhachHang: String? // ten sp
    let phoneNumber: String? // so luong
    let diaChi: String? // don vi
    let paymentStatus: String? // gia nhap
    let shippingStatus: String? // gia ban
    let priority: String? // ghi chu
    let createdDate: String? // ngay dky
    let registerDate: String?
    let listHangHoa: [OrderHangHoa]

    // Convert to dictionary
    func toDictionary() -> [String: Any] {
        return [
            "id": id ?? "",
            "tenKhachHang": tenKhachHang ?? "",
            "phoneNumber": phoneNumber ?? "",
            "diaChi": diaChi ?? "",
            "paymentStatus": paymentStatus ?? "",
            "shippingStatus": shippingStatus ?? "",
            "priority": priority ?? "",
            "createdDate": createdDate ?? "",
            "registerDate": registerDate ?? "",
            "listHangHoa": listHangHoa.map { $0.toDictionary() }
        ]
    }
}
