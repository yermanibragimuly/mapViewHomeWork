//
//  ViewController.swift
//  mapViewHomeWork
//
//  Created by Yerman Ibragimuly on 13.10.2025.
//

import UIKit
import SnapKit
import CoreLocation

class ViewController: UIViewController, UITableViewDelegate {
    private let tableView: UITableView = {
        let tv = UITableView()
        tv.separatorStyle = .none
        tv.register(HotelUITableViewCell.self, forCellReuseIdentifier: HotelUITableViewCell.identifier)
        return tv
    }()
    
    private let hotels: [Hotel] = [
        Hotel(imageName: "CupertinoHotel",
              title: "Cupertino Hotel",
              address: "10889 N De Anza Blvd, Cupertino, CA",
              coordinate: CLLocationCoordinate2D(latitude: 37.3230, longitude: -122.0322)),
        Hotel(imageName: "HiltonGardenHotel",
              title: "Hilton Garden Inn",
              address: "10741 N Wolfe Rd, Cupertino, CA",
              coordinate: CLLocationCoordinate2D(latitude: 37.3345, longitude: -122.0327)),
        Hotel(imageName: "JuniperHotel",
              title: "Juniper Hotel",
              address: "10050 S De Anza Blvd, Cupertino, CA",
              coordinate: CLLocationCoordinate2D(latitude: 37.3238, longitude: -122.0320))
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        view.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalTo(view.safeAreaLayoutGuide) }
        
        tableView.dataSource = self
        tableView.delegate = self
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: HotelUITableViewCell.identifier, for: indexPath) as! HotelUITableViewCell
        cell.hotels = hotels
        cell.delegate = self
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        tableView.bounds.height
    }
}

extension ViewController: HotelUITableViewCellDelegate {
    func didSelectHotel(_ hotel: Hotel) {
        let vc = SecondViewController()
        vc.hotel = hotel
        navigationController?.pushViewController(vc, animated: true)
    }
}


