//
//  HangHoaDetailsModel.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/02/22.
//

import Foundation

struct OrderHangHoa {
    var tenHangHoa: String?
    var soLuong: String?
    var donVi: String?
    var donGia: String?
    var thanhTien: String?
}

extension OrderHangHoa {
    func toDictionary() -> [String: Any] {
        return [
            "tenHangHoa": tenHangHoa ?? "",
            "soLuong": soLuong ?? "",
            "donVi": donVi ?? "",
            "donGia": donGia ?? "",
            "thanhTien": thanhTien ?? ""
        ]
    }
}

extension OrderHangHoa {
    init?(dictionary: [String: Any]) {
        guard let tenHangHoa = dictionary["tenHangHoa"] as? String,
              let soLuong = dictionary["soLuong"] as? String,
              let donVi = dictionary["donVi"] as? String,
              let donGia = dictionary["donGia"] as? String,
              let thanhTien = dictionary["thanhTien"] as? String else {
            return nil
        }
        self.tenHangHoa = tenHangHoa
        self.soLuong = soLuong
        self.donVi = donVi
        self.donGia = donGia
        self.thanhTien = thanhTien
    }
}
