//
//  String+Extension.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/12.
//

import Foundation

extension String {
    func toDate(format: String = "dd/MM/yyyy") -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.locale = Locale(identifier: "vi_VN")
        return dateFormatter.date(from: self)
    }
    
    func formatToVietnameseCurrency() -> String {
        // Loại bỏ các ký tự không phải số
        let cleanedString = self.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
        
        // Kiểm tra nếu chuỗi rỗng
        guard !cleanedString.isEmpty, let number = Int(cleanedString) else {
            return "0 đ"
        }
        
        // Định dạng số
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = "."
        formatter.decimalSeparator = ""
        formatter.maximumFractionDigits = 0
        
        if let formattedString = formatter.string(from: NSNumber(value: number)) {
            return "\(formattedString) đ"
        }
        
        return "\(number) đ"
    }
}

extension Date {
    func toString(format: String = "dd/MM/yyyy") -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.locale = Locale(identifier: "vi_VN")
        return dateFormatter.string(from: self)
    }
}
