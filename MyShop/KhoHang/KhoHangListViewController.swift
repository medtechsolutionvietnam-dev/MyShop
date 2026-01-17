//
//  KhoHangListViewController.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/11.
//

import UIKit

class KhoHangListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    // MARK: - Properties
    private var viewModel: HangHoaViewModel!
    private var refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setUpTableView()
        self.setupViewModel()
        self.loadProducts()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
         viewModel.startRealtimeObserver()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        viewModel.stopRealtimeObserver()
    }
    
    deinit {
        viewModel.stopRealtimeObserver()
    }
    
    // MARK: - Setup
    private func setupViewModel() {
        viewModel = HangHoaViewModel()
        viewModel.delegate = self
    }
    
    private func setUpTableView() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        
        let cellNib = UINib(nibName: "HangHoaTableViewCell", bundle: nil)
        self.tableView.register(cellNib, forCellReuseIdentifier: "HangHoaTableViewCell")
    }
    
    // show alert
    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        })
        present(alert, animated: true)
    }
    
    // MARK: - Actions
    @objc private func refreshData() {
        loadProducts()
    }
    
    private func loadProducts() {
//        activityIndicator.startAnimating()
        viewModel.loadProducts()
    }
    
    @IBAction func addButtonDidSelected(_ sender: UIButton) {
        let themhangVC = ThemHangViewController(nibName: "ThemHangViewController", bundle: nil)
        themhangVC.modalPresentationStyle = .popover
        self.present(themhangVC, animated: true, completion: nil)
    }
}

extension KhoHangListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfProducts
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "HangHoaTableViewCell") as? HangHoaTableViewCell else {
            return UITableViewCell()
        }
        if let product = viewModel.product(at: indexPath.row) {
            cell.bindData(product: product)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

extension KhoHangListViewController: HangHoaViewModelDelegate {
    
    func didLoadProducts() {
        DispatchQueue.main.async {
//            self.activityIndicator.stopAnimating()
            self.refreshControl.endRefreshing()
            self.tableView.reloadData()
        }
    }
    
    func didFailWithError(_ error: Error) {
        DispatchQueue.main.async {
//            self.activityIndicator.stopAnimating()
            self.refreshControl.endRefreshing()
            
            self.showAlert(title: "Lỗi", message: error.localizedDescription)
        }
    }
    
    func didDeleteProduct(at index: Int) {
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: index, section: 0)
            self.tableView.deleteRows(at: [indexPath], with: .automatic)
            
            // Hiển thị thông báo xóa thành công
            let alert = UIAlertController(
                title: "Thành công",
                message: "Đã xóa sản phẩm",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }
    }
}
