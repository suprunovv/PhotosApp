//
//  BonusView.swift
//  testtttttt
//
//  Created by MacBookPro on 18.09.2025.
//

import UIKit

final class BonusView: UIView {
    private let bonusImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "bonus"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let timerLabel: UILabel = {
        let timerLabel = UILabel()
        timerLabel.translatesAutoresizingMaskIntoConstraints = false
        timerLabel.textAlignment = .center
        timerLabel.font = .systemFont(ofSize: 12, weight: .medium)
        timerLabel.textColor = .white
        timerLabel.adjustsFontSizeToFitWidth = true
        return timerLabel
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .black.withAlphaComponent(0.4)
        setupBonusImageViewConstraints()
        setupTimerLabelConstraints()
        startAnimation()
        set(time: "00:00:00")
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = self.bounds.width / 2
        clipsToBounds = true
    }
    
    func set(time: String) {
        let atributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.white,
            .strokeColor: UIColor.black,
            .strokeWidth: -3
        ]
        timerLabel.attributedText = NSAttributedString(string: time, attributes: atributes)
    }
    
    private func startAnimation() {
        let animation = CABasicAnimation(keyPath: "transform.rotation.z")
        animation.fromValue = -Double.pi / 15
        animation.toValue = Double.pi / 15
        animation.duration = 0.5
        animation.autoreverses = true
        animation.repeatCount = .infinity
        bonusImageView.layer.add(animation, forKey: "rotationAnimation")
    }
    
    private func setupTimerLabelConstraints() {
        addSubview(timerLabel)
        NSLayoutConstraint.activate([
            timerLabel.widthAnchor.constraint(equalToConstant: 45),
            timerLabel.heightAnchor.constraint(equalToConstant: 15),
            timerLabel.topAnchor.constraint(equalTo: bonusImageView.bottomAnchor, constant: 8),
            timerLabel.centerXAnchor.constraint(equalTo: centerXAnchor)
        ])
    }
    
    private func setupBonusImageViewConstraints() {
        addSubview(bonusImageView)
        NSLayoutConstraint.activate([
            bonusImageView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            bonusImageView.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            bonusImageView.widthAnchor.constraint(equalToConstant: 36),
            bonusImageView.heightAnchor.constraint(equalToConstant: 45)
        ])
    }
}
