//
//  UITableViewCell.swift
//  mapViewHomeWork
//
//  Created by Yerman Ibragimuly on 14.10.2025.
//

import UIKit
import SnapKit

protocol HotelUITableViewCellDelegate: AnyObject {
    func didSelectHotel(_ hotel: Hotel)
}

class HotelUITableViewCell: UITableViewCell {
    static let identifier = "HotelUITableViewCell"
    
    weak var delegate: HotelUITableViewCellDelegate?
    
    var hotels: [Hotel] = [] {
        didSet { hotelUICollectionView.reloadData() }
    }
    
    private let hotelUICollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.itemSize = CGSize(width: 200, height: 220)
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.register(HotelUICollectionViewCell.self,
                    forCellWithReuseIdentifier: HotelUICollectionViewCell.identifier)
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear
        return cv
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(hotelUICollectionView)
        hotelUICollectionView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        hotelUICollectionView.dataSource = self
        hotelUICollectionView.delegate = self
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}

extension HotelUITableViewCell: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        hotels.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HotelUICollectionViewCell.identifier, for: indexPath) as! HotelUICollectionViewCell
        let hotel = hotels[indexPath.item]
        cell.configure(imageName: hotel.imageName, title: hotel.title)
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delegate?.didSelectHotel(hotels[indexPath.item])
    }
    
}

