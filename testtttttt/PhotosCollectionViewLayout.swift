//
//  PhotosCollectionViewLayout.swift
//  testtttttt
//
//  Created by MacBookPro on 18.09.2025.
//

import UIKit

protocol PhotosLayoutDelegate: AnyObject {
    func collectionView(
        _ collectionView: UICollectionView,
        sizeForPhotoAtIndexPath indexPath: IndexPath
    ) -> CGSize
}

final class PhotosCollectionViewLayout: UICollectionViewFlowLayout {
    private var cache: [UICollectionViewLayoutAttributes] = []
    private let numberOfColumns = 2
    private var contentHeight = CGFloat.zero
    private var contentWidth: CGFloat {
        guard let collectionView = collectionView else { return .zero }
        let insets = collectionView.contentInset
        return collectionView.bounds.width - (insets.left + insets.right)
    }
    
    var cellSpacing = CGFloat.zero
    weak var delegate: PhotosLayoutDelegate?
    
    override var collectionViewContentSize: CGSize {
        return CGSize(width: contentWidth, height: contentHeight)
    }
    
    override func prepare() {
        super.prepare()
        guard let collectionView = collectionView, let delegate = delegate else { return }
        
        cache.removeAll()
        contentHeight = CGFloat.zero
        
        let columnWidth = (contentWidth - CGFloat(numberOfColumns - 1) * cellSpacing) / CGFloat(numberOfColumns)
        
        var xOffset = [CGFloat]()
        for column in 0..<numberOfColumns {
            xOffset.append(CGFloat(column) * (columnWidth + cellSpacing))
        }
        
        var yOffset = [CGFloat](repeating: .zero, count: numberOfColumns)
        
        for item in 0..<collectionView.numberOfItems(inSection: .zero) {
            let indexPath = IndexPath(item: item, section: .zero)
            let cellSize = delegate.collectionView(collectionView, sizeForPhotoAtIndexPath: indexPath)
            
            guard
                let minY = yOffset.min(),
                let columnIndex = yOffset.firstIndex(of: minY)
            else { continue }
            
            let x = xOffset[columnIndex]
            let y = yOffset[columnIndex]
            
            let frame = CGRect(
                x: x,
                y: y,
                width: columnWidth,
                height: cellSize.height
            )
            let attributes = UICollectionViewLayoutAttributes(forCellWith: indexPath)
            attributes.frame = frame
            cache.append(attributes)
            yOffset[columnIndex] = y + cellSize.height + cellSpacing
            contentHeight = max(contentHeight, yOffset[columnIndex])
        }
    }
    
    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        return cache.filter { $0.frame.intersects(rect) }
    }
    
    override func layoutAttributesForItem(at indexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        return cache.first { $0.indexPath == indexPath }
    }
}
