//
//  HangHoaViewModel.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/12.
//

import Foundation
import FirebaseDatabase
import UIKit

protocol HangHoaViewModelDelegate: AnyObject {
    func didLoadProducts()
    func didFailWithError(_ error: Error)
    func didDeleteProduct(at index: Int)
}

class HangHoaViewModel {
    
    // MARK: - Properties
    private(set) var products: [Product] = []
    weak var delegate: HangHoaViewModelDelegate?
    private let databaseManager: HangHoaDBManager
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    
    // MARK: - Init
    init(databaseManager: HangHoaDBManager = .shared) {
        self.databaseManager = databaseManager
    }
    
    // MARK: - Public Methods
    
    /// Load all products from database
    func loadProducts() {
        databaseManager.fetchAllProducts { [weak self] products, error in
            guard let self = self else { return }
            DispatchQueue.main.async {
                if let error = error {
                    self.delegate?.didFailWithError(error)
                    return
                }
                
                if let products = products {
                    self.products = products
//                    self.sortProductsByDate()
                    self.delegate?.didLoadProducts()
                }
            }
        }
    }
    
    /// Delete product at specific index
    func deleteProduct(at index: Int) {
        guard index >= 0 && index < products.count else { return }
        
        let product = products[index]
        let productId = product.id ?? ""
        
        databaseManager.deleteProduct(productId) { [weak self] error in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                if let error = error {
                    self.delegate?.didFailWithError(error)
                } else {
                    self.products.remove(at: index)
                    self.delegate?.didDeleteProduct(at: index)
                }
            }
        }
    }
    
    /// Get product at specific index
    func product(at index: Int) -> Product? {
        guard index >= 0 && index < products.count else { return nil }
        return products[index]
    }
    
    /// Get number of products
    var numberOfProducts: Int {
        return products.count
    }
    
    /// Setup realtime observer
    func startRealtimeObserver() {
        databaseManager.observeProducts { [weak self] products in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.products = products
//                self.sortProductsByDate()
                self.delegate?.didLoadProducts()
            }
        }
    }
    
    /// Remove observer
    func stopRealtimeObserver() {
        databaseManager.removeProductsObserver()
    }
    
    // MARK: - Private Methods
//    private func sortProductsByDate() {
//        products.sort { (product1, product2) -> Bool in
//            guard let date1 = product1.createdAt?.toDate(),
//                  let date2 = product2.createdAt?.toDate() else {
//                return false
//            }
//            return date1 > date2
//        }
//    }
}
