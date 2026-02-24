//
//  DonHangViewModel.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/02/23.
//

import Foundation
import FirebaseDatabase
import UIKit

protocol DonHangViewModelDelegate: AnyObject {
    func didLoadOrders()
    func didRegisterOrder()
    func didFailWithError(_ error: Error)
    func didDeleteProduct(at index: Int)
}

class DonHangViewModel {
    // MARK: - Properties
    private(set) var orderList: [DonHangDetail] = []
    weak var delegate: DonHangViewModelDelegate?
    private let databaseManager: DonHangDBManager
    private let activityIndicator = UIActivityIndicatorView(style: .large)

    // MARK: - Init
    init(databaseManager: DonHangDBManager = .shared) {
        self.databaseManager = databaseManager
    }

    // MARK: - Public Methods

    /// Load all products from database
    func loadOrders(dateStr: String) {
        databaseManager.fetchOrdersByDate(dateStr: dateStr, completion: { [weak self] orderList, error in
            if let orderList = orderList {
                self?.orderList = orderList
                self?.delegate?.didLoadOrders()
            } else if let error = error {
                self?.delegate?.didFailWithError(error)
            }
        })
    }

    /// register order to database
    func registerOrder(order: DonHangDetail){
        databaseManager.registOrder(order, completion: { [weak self] error in
            guard let strongSelf = self else { return }
            if let error = error {
                strongSelf.delegate?.didFailWithError(error)
            } else {
                strongSelf.delegate?.didRegisterOrder()
            }
        })
    }

}
