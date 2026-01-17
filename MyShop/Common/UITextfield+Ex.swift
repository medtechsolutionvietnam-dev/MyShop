//
//  UITextfield+Ex.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/11.
//

import Foundation
import UIKit

// Nếu lỗi xảy ra khi dùng bàn phím
extension UITextField {
    func fixHapticWarning() {
        // Tắt haptic feedback cho text selection (nếu gây lỗi)
        if #available(iOS 13.0, *) {
            // Không làm gì - để mặc định
        }
    }
}

extension UITextView {
    func fixHapticWarning() {
        // Có thể cần tắt selection feedback
        if #available(iOS 13.0, *) {
            self.isEditable = true
        }
    }
}
