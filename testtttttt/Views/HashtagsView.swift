//
//  HashtagsView.swift
//  testtttttt
//
//  Created by MacBookPro on 18.09.2025.
//

import UIKit

final class HashtagsView: UIView {
    private var hashtags: [String] = []
    private let hashtagsCollectionView: UICollectionView
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Подходит для:"
        label.textColor = .white
        label.font = .systemFont(ofSize: 12, weight: .regular)
        return label
    }()
    
    override init(frame: CGRect) {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        hashtagsCollectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        super.init(frame: frame)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(hashtags: [String]) {
        self.hashtags = hashtags
        hashtagsCollectionView.reloadData()
    }
    
    func views(isHidden: Bool) {
        titleLabel.isHidden = isHidden
        hashtagsCollectionView.isHidden = isHidden
    }
    
    private func setupCell() {
        setupTitleLabelConstraints()
        setupCollectionView()
    }
    
    private func setupCollectionView() {
        hashtagsCollectionView.dataSource = self
        hashtagsCollectionView.delegate = self
        hashtagsCollectionView.register(HashtagCell.self, forCellWithReuseIdentifier: HashtagCell.reuseId)
        hashtagsCollectionView.backgroundColor = .clear
        hashtagsCollectionView.translatesAutoresizingMaskIntoConstraints = false
        hashtagsCollectionView.showsHorizontalScrollIndicator = false
        addSubview(hashtagsCollectionView)
        NSLayoutConstraint.activate([
            hashtagsCollectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            hashtagsCollectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            hashtagsCollectionView.bottomAnchor.constraint(equalTo: bottomAnchor),
            hashtagsCollectionView.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }
    
    private func setupTitleLabelConstraints() {
        addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor)
        ])
    }
}

extension HashtagsView: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        hashtags.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: HashtagCell.reuseId,
            for: indexPath
        ) as? HashtagCell else {
            return UICollectionViewCell()
        }
        cell.configure(hashtag: hashtags[indexPath.item])
        return cell
    }
}

extension HashtagsView: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let hashtag = hashtags[indexPath.item]
        let width = (hashtag as NSString).size(
            withAttributes: [.font: UIFont.systemFont(ofSize: 11, weight: .semibold)]
        ).width + 24
        return CGSize(width: width, height: 25.0)
    }
}

private final class HashtagCell: UICollectionViewCell {
    static let reuseId = "HashtagCell"
    
    private let label = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(hashtag: String) {
        label.text = "#\(hashtag)"
    }
    
    private func setupCell() {
        backgroundColor = .gray.withAlphaComponent(0.3)
        layer.cornerRadius = 13
        label.font = .systemFont(ofSize: 11, weight: .semibold)
        label.textAlignment = .center
        label.textColor = UIColor(named: "hashtagTint")
        label.translatesAutoresizingMaskIntoConstraints = false
        addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: centerXAnchor),
            label.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
