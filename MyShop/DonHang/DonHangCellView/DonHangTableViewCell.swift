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
}

extension DonHangTableViewCell: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        5
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "DetailsTableViewCell", for: indexPath) as? DetailsTableViewCell else {
            return UITableViewCell()
        }
        return cell
    }
}
