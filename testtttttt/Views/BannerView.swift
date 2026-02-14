//
//  BannerView.swift
//  testtttttt
//
//  Created by MacBookPro on 18.09.2025.
//

import UIKit

final class BannerView: UIView {
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.adjustsFontSizeToFitWidth = true
        label.textAlignment = .left
        label.text = "Try three days free trial"
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        label.textColor = .white
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.adjustsFontSizeToFitWidth = true
        label.textAlignment = .left
        label.numberOfLines = 2
        label.text = "You will get all premium templates, \nadditional stickers and no ads"
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.textColor = .lightGray
        return label
    }()
    
    private let bannerImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "bannerCollage"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupView() {
        backgroundColor = UIColor(named: "bannerBackground")
        layer.cornerRadius = 8
        setupBannerImageViewConstraints()
        setupTitleLabelConstraints()
        setupSubtitleLabelConstraints()
    }
    
    private func setupBannerImageViewConstraints() {
        addSubview(bannerImageView)
        NSLayoutConstraint.activate([
            bannerImageView.widthAnchor.constraint(equalToConstant: 98),
            bannerImageView.heightAnchor.constraint(equalToConstant: 80),
            bannerImageView.topAnchor.constraint(equalTo: topAnchor, constant: 14),
            bannerImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20)
        ])
    }
    
    private func setupTitleLabelConstraints() {
        addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 22),
            titleLabel.trailingAnchor.constraint(equalTo: bannerImageView.leadingAnchor, constant: -34)
        ])
    }
    
    private func setupSubtitleLabelConstraints() {
        addSubview(subtitleLabel)
        NSLayoutConstraint.activate([
            subtitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subtitleLabel.trailingAnchor.constraint(equalTo: bannerImageView.leadingAnchor, constant: -19)
        ])
    }
}
