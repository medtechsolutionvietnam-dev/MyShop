//
//  ThemDonViewController.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/11.
//

import UIKit

class ThemDonViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    private var numberOfRow: Int = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupTableView()
        
        // reset row = 1 when open screen
        self.numberOfRow = 1
    }
    
    // setup tableview
    private func setupTableView() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        
        let cellNib = UINib.init(nibName: "OrderProductTableViewCell", bundle: nil)
        self.tableView.register(cellNib, forCellReuseIdentifier: "OrderProductTableViewCell")
    }
    
    private func resetDataAndGoBack() {
        self.numberOfRow = 1
        self.dismiss(animated: true)
    }
    
    
    @IBAction func closeBtnDidTapped(_ sender: UIButton) {
        Util.showConfirm(vc: self,
                         title: "Cảnh báo",
                         message: "Tất cả dữ liệu sẽ bị xoá",
                         cancelTitle: "Từ chối",
                         destructiveTitle: "Xác nhận",
                         destructiveHandler: self.resetDataAndGoBack)
    }
    
    @IBAction func registerBtnDidTapped(_ sender: UIButton) {
        self.numberOfRow += 1
        tableView.reloadData()
    }
    @IBAction func themCellBtnDidTapped(_ sender: UIButton) {
        self.numberOfRow += 1
        tableView.reloadData()
    }
}

extension ThemDonViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.numberOfRow
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "OrderProductTableViewCell", for: indexPath) as? OrderProductTableViewCell else {
         return UITableViewCell()
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 75
    }
}
