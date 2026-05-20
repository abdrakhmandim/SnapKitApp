//
//  ViewController.swift
//  SnapKitApp
//
//  Created by User on 18.05.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {
    
    lazy var TextField: UITextField = {
        let textField = UITextField()
        textField.borderStyle = .roundedRect
        textField.keyboardType = .numberPad
        return textField
    }()
    
    lazy var TextField2: UITextField = {
        let textField = UITextField()
        textField.borderStyle = .roundedRect
        textField.keyboardType = .numberPad
        return textField
    }()
    
    lazy var Label : UILabel = {
        let label = UILabel()
        label.text = "Введите число:"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 20)
        return label
    }()
    
    lazy var PlusButton: UIButton = {
        let button = UIButton()
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 20
        button.backgroundColor = .blue
        
        return button
    }()
    
    lazy var MinusButton: UIButton = {
        let button = UIButton()
        button.setTitle("-", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 20
        button.backgroundColor = .blue
        return button
    }()
    
    lazy var MultyplyButton: UIButton = {
        let button = UIButton()
        button.setTitle("*", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 20
        button.backgroundColor = .blue
        return button
    }()
    
    lazy var DivButton: UIButton = {
        let button = UIButton()
        button.setTitle("/", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 20
        button.backgroundColor = .blue
        return button
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .white
        // let label = UILabel()
        //  view.addSubview(label)
        
        //   label.text = "Hello World"
        /*
         label.snp.makeConstraints { make in
         make.top.equalTo(view.safeAreaLayoutGuide).inset(100)
         make.leading.equalTo(view.safeAreaLayoutGuide).offset(40)
         make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
         */
        setupUI()
    }
    
    
    func setupUI() {
        
        view.addSubview(TextField)
        view.addSubview(TextField2)
        view.addSubview(Label)
        view.addSubview(PlusButton)
        view.addSubview(MinusButton)
        view.addSubview(MultyplyButton)
        view.addSubview(DivButton)
        
        
        Label.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        
        TextField.snp.makeConstraints { make in
            make.top.equalTo(Label.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        
        
        TextField2.snp.makeConstraints { make in
            make.top.equalTo(TextField.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        
        PlusButton.snp.makeConstraints { make in
            make.top.equalTo(TextField2.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).offset(60)
            make.trailing.equalTo(MinusButton.snp.leading).offset(-40)
            make.height.equalTo(60)
        }
        
        MinusButton.snp.makeConstraints { make in
            make.top.equalTo(TextField2.snp.bottom).offset(40)
            make.leading.equalTo(PlusButton.snp.trailing).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(60)
            make.width.equalTo(PlusButton)
            make.height.equalTo(PlusButton)
        }
        
        MultyplyButton.snp.makeConstraints { make in
            make.top.equalTo(PlusButton.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).offset(60)
            make.trailing.equalTo(DivButton.snp.leading).offset(-40)
            make.width.equalTo(PlusButton)
            make.height.equalTo(PlusButton)
        }
        
        DivButton.snp.makeConstraints { make in
            make.top.equalTo(MinusButton.snp.bottom).offset(40)
            make.leading.equalTo(MultyplyButton.snp.trailing).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(60)
            make.width.equalTo(PlusButton)
            make.height.equalTo(PlusButton)
        }
        
        
        PlusButton.addTarget(self, action: #selector(Plus), for: .touchUpInside)
        MinusButton.addTarget(self, action: #selector(Minus), for: .touchUpInside)
        MultyplyButton.addTarget(self, action: #selector(Multyply), for: .touchUpInside)
        DivButton.addTarget(self, action: #selector(Div), for: .touchUpInside)
    }
    
    
    @objc func Plus() {
        let a = TextField.text ?? ""
        let b = TextField2.text ?? ""
        let sum = (Int(a) ?? 0) + (Int(b) ?? 0)
        Label.text = String(sum)
        
    }
    
    @objc func Minus() {
        let a = TextField.text ?? ""
        let b = TextField2.text ?? ""
        let sum = (Int(a) ?? 0) - (Int(b) ?? 0)
        Label.text = String(sum)
    }
    
    @objc func Multyply() {
        let a = TextField.text ?? ""
        let b = TextField2.text ?? ""
        let sum = (Int(a) ?? 0) * (Int(b) ?? 0)
        Label.text = String(sum)
    }
    
    @objc func Div() {
        let a = TextField.text ?? ""
        let b = TextField2.text ?? ""
        if let numberA = Double(a), let numberB = Double(b) {
            if numberB == 0 {
                Label.text = "На ноль нельзя делить"
                return
            }
            let result = numberA / numberB
            Label.text = String(result)
        }
    }
    
}
