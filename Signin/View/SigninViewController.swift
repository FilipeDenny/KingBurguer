//
//  SigninViewController.swift
//  KingBurguer
//
//  Created by Filipe on 15/08/25.
//

import Foundation
import UIKit

class SigninViewController: UIViewController, SigninViewModelDelegate {
    
    let email: UITextField = {
        let ed = UITextField()
        ed.backgroundColor = .blue
        ed.placeholder = "Entre com o seu e-mail"
        ed.translatesAutoresizingMaskIntoConstraints = false
        return ed
    }()
    
    let password: UITextField = {
       let ed = UITextField()
        ed.backgroundColor = .red
        ed.placeholder = "Entre com a sua senha"
        ed.translatesAutoresizingMaskIntoConstraints = false
        return ed
    }()
    
    lazy var send: UIButton = {
       let btn = UIButton()
        btn.setTitle( "Entrar", for: .normal)
        btn.setTitleColor( .black, for: .normal)
        btn.backgroundColor = .yellow
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(sendDidTap), for: .touchUpInside)
        return btn
        
    }()
    
    var viewModel: SignInViewModel?{
        didSet {
            viewModel?.delegate = self
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor.green
        
        view.addSubview(email)
        view.addSubview(password)
        view.addSubview(send)
        
        let emailConstraints = [
            // 1. as coordenadas da esquerda (leading)
            email.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            // 2. as coordenadas da direita (trailing)
            email.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            // 3. as coordenadas do centro Y
            email.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            //4. as coordenadas (tamanhos fixo) height = altura
            email.heightAnchor.constraint(equalToConstant: 50.0),
            
        ]
        
        let passwordConstraints = [
            // 1. as coordenadas da esquerda (leading)
            password.leadingAnchor.constraint(equalTo: email.leadingAnchor),
            // 2. as coordenadas da direita (trailing)
            password.trailingAnchor.constraint(equalTo: email.trailingAnchor),
            // 3. as coordenadas do centro Y
            password.topAnchor.constraint(equalTo: email.bottomAnchor, constant: 10.0),
            //4. as coordenadas (tamanhos fixo) height = altura
            password.heightAnchor.constraint(equalToConstant: 50.0),
            
        ]
        
        let sendConstraints = [
            // 1. as coordenadas da esquerda (leading)
            send.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            // 2. as coordenadas da direita (trailing)
            send.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            // 3. as coordenadas do centro Y
            send.topAnchor.constraint(equalTo: password.bottomAnchor, constant: 10.0),
            //4. as coordenadas (tamanhos fixo) height = altura
            send.heightAnchor.constraint(equalToConstant: 50.0),
            
        ]
        
        NSLayoutConstraint.activate(emailConstraints)
        NSLayoutConstraint.activate(passwordConstraints)
        NSLayoutConstraint.activate(sendConstraints)
        
        
        
    }
    
    @objc func sendDidTap(_ sender: UIButton){
        viewModel?.send()
    }
    func viewModelDidChanged(state: SignInState) {
        print("O viewModel notificou com o state: \(state)")
        
    }

}
