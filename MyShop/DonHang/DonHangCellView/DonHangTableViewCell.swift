//
//  DonHangTableViewCell.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/12.
//

import UIKit

class DonHangTableViewCell: UITableViewCell {
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var priorityLabel: UILabel!
    @IBOutlet weak var noteLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var phoneNumberLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!

    private var listSanPham: [OrderHangHoa] = []

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.setupInit()
    }
    
    private func setupInit() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        let cellNib = UINib.init(nibName: "DetailsTableViewCell", bundle: nil)
        tableView.register(cellNib, forCellReuseIdentifier: "DetailsTableViewCell")
    }

    func fillData(donHang: DonHangDetail) {
        self.nameLabel.text = donHang.tenKhachHang
        self.phoneNumberLabel.text = donHang.phoneNumber
        self.addressLabel.text = donHang.diaChi

        self.listSanPham = donHang.listHangHoa

        // reload tableView
        tableView.reloadData()
    }
}

extension DonHangTableViewCell: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.listSanPham.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "DetailsTableViewCell", for: indexPath) as? DetailsTableViewCell else {
            return UITableViewCell()
        }
        cell.fillData(sanPham: self.listSanPham[indexPath.row])
        return cell
    }
}
