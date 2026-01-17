//
//  DonHangListViewController.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/11.
//

import UIKit

class DonHangListViewController: UIViewController {
    
    @IBOutlet weak var shipSegment: UISegmentedControl!
    @IBOutlet weak var paymentSegment: UISegmentedControl!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var dateLable: UILabel!
    
    // date picker
    private let datePicker = UIDatePicker()
    private let dateFormatter = DateFormatter()
    private var datePickerContainer: UIView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupDateLabel()
        self.setupDateFormatter()
        self.setUpTableView()
    }
    
    private func setUpTableView() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        
        let cellNib = UINib.init(nibName: "DonHangTableViewCell", bundle: nil)
        tableView.register(cellNib, forCellReuseIdentifier: "DonHangTableViewCell")
    }
    
    private func setupDateLabel() {
        // Định dạng label
        dateLable.isUserInteractionEnabled = true
        dateLable.layer.cornerRadius = 8
        dateLable.layer.borderWidth = 1
        dateLable.layer.borderColor = UIColor.systemGray4.cgColor
        dateLable.textAlignment = .center
        dateLable.clipsToBounds = true
        
        // Thêm tap gesture
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dateLabelTapped)
        )
        dateLable.addGestureRecognizer(tapGesture)
    }
    
    private func setupDateFormatter() {
        dateFormatter.dateFormat = "dd/MM/yyyy"
        dateFormatter.locale = Locale(identifier: "vi_VN")
        // Hiển thị ngày hôm nay
        dateLable.text = dateFormatter.string(from: Date())
    }
    
    @objc private func dateLabelTapped() {
        self.showDatePicker()
    }
    
    private func showDatePicker() {
        // Tính toán vị trí của label trong view controller
        let labelFrame = dateLable.convert(dateLable.bounds, to: view)
        
        // Kích thước của date picker container
        let pickerHeight: CGFloat = 300
        let pickerWidth: CGFloat = view.frame.width - 20 // Chiếm gần hết chiều rộng
        
        // Tạo container view
        let containerView = UIView()
        containerView.backgroundColor = .systemBackground
        containerView.layer.cornerRadius = 12
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.2
        containerView.layer.shadowRadius = 8
        containerView.layer.shadowOffset = CGSize(width: 0, height: 4)
        containerView.layer.masksToBounds = false
        containerView.layer.borderWidth = 1
        containerView.layer.borderColor = UIColor.systemGray4.cgColor
        
        // Căn chỉnh popup với label
        let xPosition = max(10, min(labelFrame.origin.x, view.frame.width - pickerWidth - 10))
        let yPosition = labelFrame.origin.y + labelFrame.height + 5
        
        containerView.frame = CGRect(
            x: xPosition,
            y: yPosition,
            width: pickerWidth,
            height: pickerHeight
        )
        
        // Cấu hình DatePicker
        datePicker.datePickerMode = .date
        datePicker.date = dateFormatter.date(from: dateLable.text ?? "") ?? Date()
        datePicker.locale = Locale(identifier: "vi_VN")
        
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        }
        
        datePicker.frame = CGRect(
            x: 10,
            y: 10,
            width: pickerWidth - 20,
            height: 230
        )
        
        // Tạo toolbar
        let toolbar = UIToolbar()
        toolbar.frame = CGRect(
            x: 10,
            y: 240,
            width: pickerWidth - 20,
            height: 50
        )
        
        let doneButton = UIBarButtonItem(
            title: "Xong",
            style: .prominent,
            target: self,
            action: #selector(datePickerDone)
        )
        
        let cancelButton = UIBarButtonItem(
            title: "Hủy",
            style: .plain,
            target: self,
            action: #selector(datePickerCancel)
        )
        
        let flexibleSpace = UIBarButtonItem(
            barButtonSystemItem: .flexibleSpace,
            target: nil,
            action: nil
        )
        
        toolbar.setItems([cancelButton, flexibleSpace, doneButton], animated: false)
        
        // Thêm vào container
        containerView.addSubview(datePicker)
        containerView.addSubview(toolbar)
        
        // Thêm vào view
        view.addSubview(containerView)
        datePickerContainer = containerView
        
        // Thêm mũi tên chỉ vào label (tùy chọn)
        addArrowPointer(to: containerView, pointingTo: labelFrame)
        
        // Animation hiển thị từ trên xuống
        containerView.transform = CGAffineTransform(translationX: 0, y: -20)
        containerView.alpha = 0
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: [], animations: {
            containerView.transform = .identity
            containerView.alpha = 1
        })
    }

    private func addArrowPointer(to container: UIView, pointingTo labelFrame: CGRect) {
        let arrowSize: CGFloat = 10
        
        // Tạo layer hình tam giác
        let arrowLayer = CAShapeLayer()
        let arrowPath = UIBezierPath()
        
        // Tính toán vị trí của mũi tên
        let arrowX = labelFrame.midX - container.frame.origin.x - arrowSize
        
        // Vẽ tam giác
        arrowPath.move(to: CGPoint(x: arrowX, y: -arrowSize))
        arrowPath.addLine(to: CGPoint(x: arrowX + arrowSize, y: 0))
        arrowPath.addLine(to: CGPoint(x: arrowX - arrowSize, y: 0))
        arrowPath.close()
        
        arrowLayer.path = arrowPath.cgPath
        arrowLayer.fillColor = UIColor.systemBackground.cgColor
        arrowLayer.strokeColor = UIColor.systemGray4.cgColor
        arrowLayer.lineWidth = 1
        
        // Thêm vào container
        container.layer.addSublayer(arrowLayer)
    }
    
    @objc private func datePickerDone() {
        // Cập nhật label với ngày đã chọn
        dateLable.text = dateFormatter.string(from: datePicker.date)
        hideDatePicker()
    }
    
    @objc private func datePickerCancel() {
        hideDatePicker()
    }
    
    private func hideDatePicker() {
        guard let container = datePickerContainer else { return }
        
        UIView.animate(withDuration: 0.3, animations: {
            container.frame.origin.y = self.view.frame.height
        }) { _ in
            container.removeFromSuperview()
            self.datePickerContainer = nil
        }
    }
    
    @IBAction func addButtonDidSelected(_ sender: UIButton) {
        let themDonVC = ThemDonViewController(nibName: "ThemDonViewController", bundle: nil)
        themDonVC.modalPresentationStyle = .popover
        self.present(themDonVC, animated: true, completion: nil)
    }
}

extension DonHangListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "DonHangTableViewCell", for: indexPath) as? DonHangTableViewCell else {
                return UITableViewCell()
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
