//
//  TravelListViewController.swift
//  4_3_Lesson
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import UIKit

class TravelListViewController: UIViewController {
    private var presenter: TravelListModel!
    
    private lazy var tableView: UITableView = {
        $0.backgroundColor = .darkBackground
        $0.separatorColor = .darkText
        $0.register(TravelItemCell.self, forCellReuseIdentifier: "TravelItemCell")
        $0.delegate = self
        $0.dataSource = self
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UITableView())
    
    private lazy var addButton: UIButton = {
        $0.setTitle("+", for: .normal)
        $0.titleLabel?.font = UIFont.systemFont(ofSize: 30, weight: .thin)
        $0.setTitleColor(.emeraldGreen, for: .normal)
        $0.backgroundColor = .darkText
        $0.layer.cornerRadius = 25
        $0.layer.masksToBounds = true
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.addTarget(self, action: #selector(addButtonTapped), for: .touchUpInside)
        return $0
    }(UIButton())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBarWithImage()
        setupPresenter()
//        setupUI()
        setupConstraints()
        
    }
    
    private func setupPresenter() {
        presenter = TravelListModel(view: self)
    }

    private func setupNavigationBarWithImage() {
        navigationController?.navigationBar.prefersLargeTitles = true
        if let image = UIImage(named: "1") {
            let imageView = UIImageView(image: image)
            imageView.contentMode = .scaleAspectFill
            imageView.clipsToBounds = true
            navigationController?.navigationBar.addSubview(imageView)
            navigationController?.navigationBar.sendSubviewToBack(imageView)
            imageView.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                imageView.topAnchor.constraint(equalTo: navigationController!.navigationBar.topAnchor),
                imageView.bottomAnchor.constraint(equalTo: navigationController!.navigationBar.bottomAnchor),
                imageView.leadingAnchor.constraint(equalTo: navigationController!.navigationBar.leadingAnchor),
                imageView.trailingAnchor.constraint(equalTo: navigationController!.navigationBar.trailingAnchor),
            ])
        }
        let titleLabel = UILabel()
        titleLabel.text = "КРУГОСВЕТКА 2015"
        titleLabel.textColor = .white
        titleLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLabel.textAlignment = .right
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.numberOfLines = 0
 
        navigationController?.navigationBar.addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.centerYAnchor.constraint(equalTo: navigationController!.navigationBar.centerYAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: navigationController!.navigationBar.bottomAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: navigationController!.navigationBar.leadingAnchor, constant: 15),
            titleLabel.trailingAnchor.constraint(equalTo: navigationController!.navigationBar.centerXAnchor),
        ])
        
    }
    
    @objc private func addButtonTapped() {
        showAddAlert()
    }
    
    private func showAddAlert() {
        let alert = UIAlertController(title: "Новая покупка",
                                    message: "Что ещё нужно для поездки?",
                                    preferredStyle: .alert)
        
        alert.addTextField { textField in
            textField.placeholder = "Например: Дождевик"
            textField.textColor = .white
        }
        
        let addAction = UIAlertAction(title: "Добавить", style: .default) { [weak self] _ in
            guard let text = alert.textFields?.first?.text else { return }
            self?.presenter.addItem(text)
        }
        
        let cancelAction = UIAlertAction(title: "Отмена", style: .cancel)
        alert.addAction(addAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }
    
    private func setupConstraints() {
        view.addSubview(tableView)
        view.addSubview(addButton)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            addButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            addButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            addButton.widthAnchor.constraint(equalToConstant: 50),
            addButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}

extension TravelListViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter.itemsCount
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "TravelItemCell", for: indexPath) as? TravelItemCell else {
            return UITableViewCell()
        }
        
        let item = presenter.item(at: indexPath.row)
        cell.configure(with: item)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        presenter.toggleItem(at: indexPath.row)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return presenter.canDeleteItem(at: indexPath.row)
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            presenter.deleteItem(at: indexPath.row)
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Удалить"
    }
}

extension TravelListViewController: TravelListModelProtocol {
    func reloadTable() {
        tableView.reloadData()
    }
    
    func insertRow(at index: Int) {
        let indexPath = IndexPath(row: index, section: 0)
        tableView.insertRows(at: [indexPath], with: .automatic)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
        }
    }
    
    func updateRow(at index: Int) {
        let indexPath = IndexPath(row: index, section: 0)
        
        UIView.transition(with: tableView, duration: 0.3, options: .transitionCrossDissolve) {
            self.tableView.reloadRows(at: [indexPath], with: .fade)
        }
    }
    
    func showError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension NSShadow {
    func apply(_ block: (NSShadow) -> Void) -> NSShadow {
        block(self)
        return self
    }
}
