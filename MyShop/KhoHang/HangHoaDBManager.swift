//
//  HangHoaDBManager.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/12.
//

import Foundation
import FirebaseDatabase
import UIKit

class HangHoaDBManager {
    static let shared = HangHoaDBManager()
    private let databaseRef = Database.database().reference()
    
    private var productsRef: DatabaseReference {
        return databaseRef.child("products")
    }
    
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    
    // MARK: - Lấy toàn bộ sản phẩm
    func fetchAllProducts(completion: @escaping ([Product]?, Error?) -> Void) {
        self.activityIndicator.startAnimating()
        self.productsRef.observeSingleEvent(of: .value) { snapshot in
            var products: [Product] = []
            
            for child in snapshot.children {
                if let snapshot = child as? DataSnapshot,
                   let dict = snapshot.value as? [String: Any] {
                    
                    let product = Product(
                        id: dict["id"] as? String,
                        productName: dict["productName"] as? String,
                        inventory: dict["inventory"] as? String,
                        unit: dict["unit"] as? String,
                        importPrice: dict["importPrice"] as? String,
                        salePrice: dict["salePrice"] as? String,
                        description: dict["description"] as? String,
                        createdAt: dict["createdAt"] as? String
                    )
                    products.append(product)
                }
            }
            
            // Sắp xếp theo ngày tạo (nếu cần)
            // products.sort { $0.createdAt ?? "" > $1.createdAt ?? "" }
            
            completion(products, nil)
            self.activityIndicator.stopAnimating()
        } withCancel: { error in
            completion(nil, error)
            self.activityIndicator.stopAnimating()
        }
        self.activityIndicator.stopAnimating()
    }
    
    // MARK: - Lấy sản phẩm theo realtime (tự động cập nhật khi có thay đổi)
    func observeProducts(completion: @escaping ([Product]) -> Void) {
        self.activityIndicator.startAnimating()
        productsRef.observe(.value) { snapshot in
            var products: [Product] = []
            
            for child in snapshot.children {
                if let snapshot = child as? DataSnapshot,
                   let dict = snapshot.value as? [String: Any] {
                    
                    let product = Product(
                        id: dict["id"] as? String,
                        productName: dict["productName"] as? String,
                        inventory: dict["inventory"] as? String,
                        unit: dict["unit"] as? String,
                        importPrice: dict["importPrice"] as? String,
                        salePrice: dict["salePrice"] as? String,
                        description: dict["description"] as? String,
                        createdAt: dict["createdAt"] as? String
                    )
                    products.append(product)
                }
            }
            self.activityIndicator.stopAnimating()
            completion(products)
        }
        self.activityIndicator.stopAnimating()
    }
    
    // MARK: - Hàm xóa observer khi không cần thiết
    func removeProductsObserver() {
        productsRef.removeAllObservers()
    }
    
    // Save Product
    func saveProduct(_ product: Product, completion: @escaping (Error?) -> Void) {
        let productId = product.id?.isEmpty ?? true ? productsRef.childByAutoId().key! : product.id!
        let productData = product.toDictionary()
        
        productsRef.child(productId).setValue(productData) { error, _ in
            completion(error)
        }
    }
    
    // Delete Product
    func deleteProduct(_ productId: String, completion: @escaping (Error?) -> Void) {
        // Tìm sản phẩm theo ID trong database
        productsRef.queryOrdered(byChild: "id").queryEqual(toValue: productId)
            .observeSingleEvent(of: .value) { snapshot in
                if snapshot.exists() {
                    for child in snapshot.children {
                        if let snap = child as? DataSnapshot {
                            snap.ref.removeValue { error, _ in
                                completion(error)
                            }
                            return
                        }
                    }
                    completion(nil)
                } else {
                    // Nếu không tìm thấy theo id, thử tìm theo key
                    self.productsRef.child(productId).removeValue { error, _ in
                        completion(error)
                    }
                }
            }
    }
}
