//
//  ThemDonViewController.swift
//  MyShop
//
//  Created by pham-van-hiep on 2026/01/11.
//

import UIKit

class ThemDonViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!

    @IBOutlet weak var customerNameTF: UITextField!             // ten khach hang text field
    @IBOutlet weak var customerPhoneNumberTF: UITextField!      // so dien thoai text field
    @IBOutlet weak var customerAddressTF: UITextField!          // dia chi khach hang text field

    @IBOutlet weak var paymentStatusSegment: UISegmentedControl!  // trang thai thoanh toan
    @IBOutlet weak var shippingStatusSegment: UISegmentedControl! // trang thai ship

    @IBOutlet weak var orderDateLabel: UILabel! // ngay len don

    @IBOutlet weak var priorityButton: UIButton!
    @IBOutlet weak var themSPButton: UIButton!

    // date picker
    private let datePicker = UIDatePicker()
    private let dateFormatter = DateFormatter()
    private var datePickerContainer: UIView?

    private var selectedIndex = 1

    private var viewModel: DonHangViewModel!

    var listOrder: [OrderHangHoa] = []

    private var numberOfRow: Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupTableView()
        
        // reset row = 1 when open screen
        self.numberOfRow = 1
        self.setupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Cập nhật dữ liệu mới nhất mỗi khi màn hình xuất hiện
        listOrder = OrderDataManager.shared.products
        tableView.reloadData()
    }

    // setup tableview
    private func setupTableView() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        
        let cellNib = UINib.init(nibName: "OrderProductTableViewCell", bundle: nil)
        self.tableView.register(cellNib, forCellReuseIdentifier: "OrderProductTableViewCell")
    }
    
    private func resetDataAndGoBack() {
        self.numberOfRow = 0
        self.dismiss(animated: true)
    }

    private func setupUI() {
        self.paymentStatusSegment.selectedSegmentIndex = 0
        self.shippingStatusSegment.selectedSegmentIndex = 0
        self.customerNameTF.text = ""
        self.customerPhoneNumberTF.text = ""
        self.customerAddressTF.text = ""

        self.setupDateLabel()
        self.setupDateFormatter()
        OrderDataManager.shared.removeAll()

        self.layoutButton(button: self.priorityButton)
        self.layoutButton(button: self.themSPButton)

        self.viewModel = DonHangViewModel()
        viewModel.delegate = self
    }

    private func setupDateLabel() {
        // Định dạng label
        self.orderDateLabel.isUserInteractionEnabled = true
        self.orderDateLabel.layer.cornerRadius = 8
        self.orderDateLabel.layer.borderWidth = 1
        self.orderDateLabel.layer.borderColor = UIColor.systemGray4.cgColor
        self.orderDateLabel.textAlignment = .center
        self.orderDateLabel.clipsToBounds = true

        // Thêm tap gesture
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dateLabelTapped)
        )
        self.orderDateLabel.addGestureRecognizer(tapGesture)
    }

    private func layoutButton(button: UIButton) {
        button.layer.cornerRadius = 4
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.tintColor.cgColor
    }

    private func setupDateFormatter() {
        dateFormatter.dateFormat = "dd/MM/yyyy"
        dateFormatter.locale = Locale(identifier: "vi_VN")
        // Hiển thị ngày hôm nay
        self.orderDateLabel.text = dateFormatter.string(from: Date())
    }

    @objc private func dateLabelTapped() {
        self.showDatePicker()
    }

    private func showDatePicker() {
        // Tính toán vị trí của label trong view controller
        let labelFrame = self.orderDateLabel.convert(self.orderDateLabel.bounds, to: view)

        // Kích thước của date picker container
        let pickerHeight: CGFloat = 300
        let pickerWidth: CGFloat = view.frame.width - 40 // Chiếm gần hết chiều rộng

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
        datePicker.date = dateFormatter.date(from: self.orderDateLabel.text ?? "") ?? Date()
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
        self.orderDateLabel.text = dateFormatter.string(from: datePicker.date)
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

    // make register data
    private func makeRegisterData() -> DonHangDetail {
        var paymentStatus = "0"
        var shippingStatus = "0"
        var priority = "1"

        if self.paymentStatusSegment.selectedSegmentIndex == 1 {
            paymentStatus = "1"
        }

        if self.shippingStatusSegment.selectedSegmentIndex == 1 {
            shippingStatus = "1"
        }

        if self.priorityButton.title(for: .normal) == "Cao" {
            priority = "0"
        } else if self.priorityButton.title(for: .normal) == "Thấp" {
            priority = "2"
        }

        var registerDate = "2026-01-01 00:00:00"
        let dateformater = DateFormatter()
        dateformater.dateFormat = "yyyy-MM-dd HH:mm:ss"
        dateformater.locale = Locale(identifier: "vi_VN")
        registerDate = dateformater.string(from: Date())

        let registerData: DonHangDetail = .init(id: "",
                                                tenKhachHang: self.customerNameTF.text ?? "",
                                                phoneNumber: self.customerPhoneNumberTF.text ?? "",
                                                diaChi: self.customerAddressTF.text ?? "",
                                                paymentStatus: paymentStatus,
                                                shippingStatus: shippingStatus,
                                                priority: priority,
                                                createdDate: self.orderDateLabel.text ?? "",
                                                registerDate: registerDate,
                                                listHangHoa: self.listOrder
        )
        return registerData
    }

    // show Alert
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        self.present(alert, animated: true, completion: nil)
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
        viewModel.registerOrder(order: self.makeRegisterData())
    }
    @IBAction func themCellBtnDidTapped(_ sender: UIButton) {
//        self.numberOfRow += 1
//        tableView.reloadData()
        let vc = HangHoaDetailsViewController(nibName: "HangHoaDetailsViewController", bundle: nil)
        vc.delegate = self
        vc.modalPresentationStyle = .popover
        self.present(vc, animated: true, completion: nil)
    }

    @IBAction func priorityBtnDidTapped(_ sender: UIButton) {
        let popupSelect = GCPopUpSelectViewController()
        popupSelect.setupPopup(sourceView: sender, parentVC: self, popupSize: CGSize(width: 220, height: 180), permittedArrowDirections: .any)
        let options = ["Cao","Trung bình","Thấp"]
        popupSelect.setContents(contents: options,
                                accessoryType: .checkmark,
                                indexSelected: self.selectedIndex)
        popupSelect.showPopup()

        // action
        popupSelect.didSelectRowAt = { [weak self] index, priorityStr in
            guard let strongSelf = self else { return }
            strongSelf.priorityButton.setTitle(priorityStr, for: .normal)
            strongSelf.priorityButton.titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .medium)
            strongSelf.selectedIndex = index
        }
    }
}

extension ThemDonViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listOrder.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "OrderProductTableViewCell", for: indexPath) as? OrderProductTableViewCell else {
         return UITableViewCell()
        }
        cell.fillData(order: listOrder[indexPath.row], index: indexPath.row)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
}

extension ThemDonViewController: HangHoaDetailsDelegate {
    func didAddProduct() {
        // Cập nhật mảng products từ DataManager và reload table
        listOrder = OrderDataManager.shared.products
        self.tableView.reloadData()
    }
}

extension ThemDonViewController: UIPopoverPresentationControllerDelegate {
    func adaptivePresentationStyle(for controller: UIPresentationController, traitCollection: UITraitCollection) -> UIModalPresentationStyle {
        return .none
    }
}

extension ThemDonViewController: DonHangViewModelDelegate {
    func didLoadOrders() {
        print("Don hang loaded")
    }
    
    func didRegisterOrder() {
        let alert = UIAlertController(title: "Thông báo", message: "Đăng ký đơn hàng thành công", preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default, handler: { _ in
            self.resetDataAndGoBack()
        })
        alert.addAction(okAction)
        self.present(alert, animated: true, completion: nil)
    }
    
    func didFailWithError(_ error: any Error) {
        self.showAlert(title: "Thông báo", message: "Đăng ký đơn hàng thất bại")
    }
    
    func didDeleteProduct(at index: Int) {
        self.showAlert(title: "Thông báo", message: "Xóa sản phẩm thành công")
    }
    
}
