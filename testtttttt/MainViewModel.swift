//
//  MainViewModel.swift
//  testtttttt
//
//  Created by MacBookPro on 19.09.2025.
//

import Foundation

protocol MainViewModelProtocol {
    var imageNames: (([String]) -> Void)? { get set }
    var hashtags: (([String]) -> Void)? { get set }
    func getData()
}

final class MainViewModel: MainViewModelProtocol {
    var imageNames: (([String]) -> Void)?
    var hashtags: (([String]) -> Void)?
    
    func getData() {
        let images = ["previewZero", "previewOne", "previewZero",  "previewTwo", "previewFour", "previewFive"]
        let hashtags = ["Осень", "Портрет", "Insta-стиль", "Люди", "Природа"]
        self.imageNames?(images)
        self.hashtags?(hashtags)
    }
}
