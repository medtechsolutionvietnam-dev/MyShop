//
//  Util.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/13.
//

import Foundation
import UIKit

class Util: NSObject {
    class func showConfirm(vc: UIViewController, title: String?, message: String?, cancelTitle: String?, destructiveTitle: String?, destructiveHandler: @escaping () -> Void) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancelTitle, style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: destructiveTitle, style: .destructive, handler: { _ in destructiveHandler() }))
        vc.present(alert, animated: true, completion: nil)
    }
}
