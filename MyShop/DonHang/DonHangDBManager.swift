//
//  DonHangDBManager.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/02/23.
//

import Foundation
import FirebaseDatabase
import UIKit

class DonHangDBManager {
    static let shared = DonHangDBManager()
    private let databaseRef = Database.database().reference()

    private var ordersRef: DatabaseReference {
        return databaseRef.child("DonHang")
    }

    // MARK: - Đăng ký đơn hàng mới
    func registOrder(_ order: DonHangDetail, completion: @escaping (Error?) -> Void) {
        // Tạo ID tự động cho đơn hàng
        guard let orderID = ordersRef.childByAutoId().key else {
            let error = NSError(domain: "DonHangDBManager", code: -1,
                                userInfo: [NSLocalizedDescriptionKey: "Không thể tạo ID cho đơn hàng"])
            completion(error)
            return
        }

        // Gán ID vào đơn hàng (giả sử model có thuộc tính id)
        var mutableOrder = order
        mutableOrder.id = orderID

        // Chuyển đối tượng thành dictionary
        let orderData = mutableOrder.toDictionary()

        // Lưu lên Firebase
        ordersRef.child(orderID).setValue(orderData) { error, _ in
            completion(error)
        }
    }

    // MARK: - Lấy tất cả đơn hàng
    func fetchAllOrders(completion: @escaping ([DonHangDetail]?, Error?) -> Void) {
        ordersRef.observeSingleEvent(of: .value) { snapshot in
            var orderList: [DonHangDetail] = []

            for child in snapshot.children {
                guard let snapshot = child as? DataSnapshot,
                      let dict = snapshot.value as? [String: Any] else { continue }

                // Xử lý mảng hàng hoá (listHangHoa)
                let hangHoaArray = dict["listHangHoa"] as? [[String: Any]] ?? []

                // Tạo đối tượng DonHangDetail
                let order = DonHangDetail(
                    id: snapshot.key,  // Lưu ID của snapshot
                    tenKhachHang: dict["tenKhachHang"] as? String,
                    phoneNumber: dict["phoneNumber"] as? String,
                    diaChi: dict["diaChi"] as? String,
                    paymentStatus: dict["paymentStatus"] as? String,
                    shippingStatus: dict["shippingStatus"] as? String,
                    priority: dict["priority"] as? String,
                    createdDate: dict["createdDate"] as? String,
                    registerDate: dict["registerDate"] as? String,
                    listHangHoa: hangHoaArray as? [OrderHangHoa] ?? []
                )
                orderList.append(order)
            }

            // Sắp xếp theo registerDate (giả sử format "dd/MM/yyyy HH:mm")
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd/MM/yyyy HH:mm"
            orderList.sort {
                guard let date1 = dateFormatter.date(from: $0.registerDate ?? ""),
                      let date2 = dateFormatter.date(from: $1.registerDate ?? "") else {
                    return false
                }
                return date1 > date2
            }

            completion(orderList, nil)
        } withCancel: { error in
            completion(nil, error)
        }
    }

    /// Lấy danh sách đơn hàng trong khoảng thời gian từ startDate đến endDate
    func fetchOrdersByDate(dateStr: String, completion: @escaping ([DonHangDetail]?, Error?) -> Void) {
        let query = ordersRef
            .queryOrdered(byChild: "createdDate")
            .queryStarting(atValue: dateStr)

        query.observeSingleEvent(of: .value) { snapshot in
            var orderList: [DonHangDetail] = []

            for child in snapshot.children {
                guard let snapshot = child as? DataSnapshot,
                      let dict = snapshot.value as? [String: Any] else { continue }

                // Xử lý listHangHoa
                let hangHoaArray = dict["listHangHoa"] as? [[String: Any]] ?? []
                let listHangHoa = hangHoaArray.compactMap { OrderHangHoa(dictionary: $0) }

                let order = DonHangDetail(
                    id: snapshot.key,
                    tenKhachHang: dict["tenKhachHang"] as? String,
                    phoneNumber: dict["phoneNumber"] as? String,
                    diaChi: dict["diaChi"] as? String,
                    paymentStatus: dict["paymentStatus"] as? String,
                    shippingStatus: dict["shippingStatus"] as? String,
                    priority: dict["priority"] as? String,
                    createdDate: dict["createdDate"] as? String,
                    registerDate: dict["registerDate"] as? String,
                    listHangHoa: listHangHoa
                )
                orderList.append(order)
            }
            completion(orderList, nil)
        } withCancel: { error in
            completion(nil, error)
        }
    }
}
