//
//  MainViewController.swift
//  testtttttt
//
//  Created by MacBookPro on 18.09.2025.
//

import UIKit

final class MainViewController: UIViewController {
    private let bonusView = BonusView()
    private let bannerView = BannerView()
    private let hashtagsView = HashtagsView()
    private var bonusViewModel: BonusViewModelProtocol?
    private var mainViewModel: MainViewModelProtocol?
    private var collectionView: UICollectionView?
    private var startY = CGFloat.zero
    private var hashtagsTopConstraint: NSLayoutConstraint?
    private var hashtags: [String] = []
    private var images: [UIImage] = []
    
    private var flowLayout: UICollectionViewFlowLayout {
        let layout = PhotosCollectionViewLayout()
        layout.cellSpacing = 8
        layout.scrollDirection = .vertical
        return layout
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        getData()
    }
    
    private func getData() {
        mainViewModel = MainViewModel()
        mainViewModel?.hashtags = { [weak self] hashtags in
            self?.hashtags = hashtags
            self?.hashtagsView.configure(hashtags: hashtags)
        }
        mainViewModel?.imageNames = { [weak self] names in
            names.forEach { name in
                guard let image = UIImage(named: name) else { return }
                self?.images.append(image)
            }
            self?.collectionView?.reloadData()
        }
        mainViewModel?.getData()
    }
    
    private func setupView() {
        view.backgroundColor = .black
        setupBannerViewConstraints()
        setupHashtagsViewConstraints()
        setupCollectionView()
        setupBonusView()
    }
    
    private func setupCollectionView() {
        collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: flowLayout
        )
        guard let collectionView else { return }
        collectionView.dataSource = self
        collectionView.delegate = self
        if let layout = collectionView.collectionViewLayout as? PhotosCollectionViewLayout {
            layout.delegate = self
        }
        collectionView.showsVerticalScrollIndicator = false
        collectionView.register(
            PhotoCollectionViewCell.self,
            forCellWithReuseIdentifier: PhotoCollectionViewCell.reuseId
        )
        collectionView.backgroundColor = .clear
        collectionView.alwaysBounceVertical = true 
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            collectionView.topAnchor.constraint(equalTo: hashtagsView.bottomAnchor, constant: 15),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func setupBonusView() {
        bonusViewModel = BonusViewModel(totalSeconds: 100)
        bonusViewModel?.onTimerUpdate = { [weak self] time in
            DispatchQueue.main.async {
                self?.bonusView.set(time: time)
            }
        }
        
        bonusViewModel?.onTimerFinished = { [weak self] in
            DispatchQueue.main.async {
                self?.bonusView.isHidden = true
            }
        }
        setupBonusViewConstraints()
    }
    
    private func setupHashtagsViewConstraints() {
        hashtagsView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(hashtagsView)
        view.sendSubviewToBack(hashtagsView)
        hashtagsTopConstraint = hashtagsView.topAnchor.constraint(equalTo: bannerView.bottomAnchor, constant: 15)
        guard let hashtagsTopConstraint else { return }
        NSLayoutConstraint.activate([
            hashtagsView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            hashtagsView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            hashtagsTopConstraint,
            hashtagsView.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    private func setHashtagsView(height: CGFloat) {
        UIView.animate(withDuration: 0.3) {
            self.hashtagsTopConstraint?.constant = height
            self.view.layoutIfNeeded()
        }
    }
    
    private func setupBonusViewConstraints() {
        bonusView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bonusView)
        collectionView?.bringSubviewToFront(bonusView)
        NSLayoutConstraint.activate([
            bonusView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -14),
            bonusView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -7),
            bonusView.widthAnchor.constraint(equalToConstant: 88),
            bonusView.heightAnchor.constraint(equalToConstant: 88)
        ])
    }
    
    private func setupBannerViewConstraints() {
        bannerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bannerView)
        NSLayoutConstraint.activate([
            bannerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            bannerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 14),
            bannerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -14),
            bannerView.heightAnchor.constraint(equalToConstant: 108)
        ])
    }
    
    @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
        let translationY = gesture.translation(in: view).y
        switch gesture.state {
        case .began:
            startY = translationY
        case .changed:
            let deltaY = translationY - startY
            if deltaY > 50 {
                setHashtagsView(height: 15)
            } else if deltaY < -50 {
                setHashtagsView(height: -60)
            }
        default:
            break
        }
    }
}

extension MainViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: PhotoCollectionViewCell.reuseId,
            for: indexPath
        ) as? PhotoCollectionViewCell else {
            return UICollectionViewCell()
        }
        cell.configure(image: images[indexPath.item])
        return cell
    }
}

extension MainViewController: PhotosLayoutDelegate {
    func collectionView(_ collectionView: UICollectionView, sizeForPhotoAtIndexPath indexPath: IndexPath) -> CGSize {
        let imageSize = images[indexPath.item].size
        guard imageSize.height > .zero, imageSize.width > .zero else {
            return CGSize.zero
        }
        let cellWidth = (UIScreen.main.bounds.width / 2) - 20
        let aspectRatio = imageSize.height / imageSize.width
        let cellHeight = cellWidth * aspectRatio
        return CGSize(width: cellWidth, height: cellHeight)
    }
}

extension MainViewController: UICollectionViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let translationY = scrollView.panGestureRecognizer.translation(in: scrollView).y
        if translationY > 100 {
            setHashtagsView(height: 15)
        } else if translationY < -100 {
            setHashtagsView(height: -60)
        }
    }
}
