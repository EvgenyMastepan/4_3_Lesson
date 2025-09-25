//
//  ViewController.swift
//  4_3_Lesson
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import UIKit

class ViewController: UIViewController {
    
    private var presenter: ViewControllerModel!
    
    lazy var digitLabel: UILabel = {
//        $0.text = "314"
        $0.font = UIFont.systemFont(ofSize: 100, weight: .thin)
        $0.textColor = .white
        $0.textAlignment = .center
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UILabel())
    
    lazy var decreaseButton = CustomButton(symbol: "<")
    lazy var increaseButton = CustomButton(symbol: ">", textColor: .emeraldGreen, roundedCorners: [.layerMaxXMaxYCorner, .layerMaxXMinYCorner])
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupPresenter()
        setupConstraints()
        setupButtonActions()
    }

    private func setupPresenter() {
        presenter = ViewControllerModel(view: self)
        presenter.viewDidLoad()
    }
    
    private func setupConstraints() {
        self.view.backgroundColor = .black
        self.view.addSubview(digitLabel)
        self.view.addSubview(decreaseButton)
        self.view.addSubview(increaseButton)
        NSLayoutConstraint.activate([
            digitLabel.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor, constant: -200),
            digitLabel.heightAnchor.constraint(equalToConstant: 200),
            digitLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 10),
            digitLabel.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -10),
            
            decreaseButton.centerYAnchor.constraint(equalTo: digitLabel.centerYAnchor),
            decreaseButton.heightAnchor.constraint(equalToConstant: 200),
            decreaseButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 10),
            decreaseButton.widthAnchor.constraint(equalToConstant: 75),
            
            increaseButton.centerYAnchor.constraint(equalTo: digitLabel.centerYAnchor),
            increaseButton.heightAnchor.constraint(equalToConstant: 200),
            increaseButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -10),
            increaseButton.widthAnchor.constraint(equalToConstant: 75),
        ])
    }
    
    private func setupButtonActions() {
        decreaseButton.addTarget(self, action: #selector(decreaseTapped), for: .touchUpInside)
        increaseButton.addTarget(self, action: #selector(increaseTapped), for: .touchUpInside)
    }
    @objc private func decreaseTapped() {
        presenter.decreaseButtonTapped()
    }
    @objc private func increaseTapped() {
        presenter.increaseButtonTapped()
    }
}

extension ViewController: ViewControllerModelProtocol {
    func updateDigit(_ value: Int) {
        digitLabel.text = "\(value)"
        UIView.transition(with: digitLabel, duration: 0.2, options: .transitionFlipFromBottom) {
            self.digitLabel.text = "\(value)"
        }
    }
}
