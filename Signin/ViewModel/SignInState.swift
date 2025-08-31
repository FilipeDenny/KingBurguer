//
//  SignInState.swift
//  KingBurguer
//
//  Created by Filipe on 26/08/25.
//

import Foundation

enum SignInState {
    case none
    case loading
    case goToHome
    case error(String)
}

