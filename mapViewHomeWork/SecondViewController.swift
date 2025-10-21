//
//  SecondViewController.swift
//  mapViewHomeWork
//
//  Created by Yerman Ibragimuly on 20.10.2025.
//

import UIKit
import SnapKit
import MapKit

class SecondViewController: UIViewController, MKMapViewDelegate {
    var hotel: Hotel?
    
    private let imageView = UIImageView()
    private let infoLabel = UILabel()
    private let addressLabel = UILabel()
    private let mapView = MKMapView()
    
    private let appleCoordinate = CLLocationCoordinate2D(latitude: 37.33182, longitude: -122.03118)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        mapView.delegate = self
        applyHotel()
        buildWalkingRouteIfPossible()
        setupTapGesture()
    }
    
    private func setupUI() {
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 12
        imageView.clipsToBounds = true
        
        infoLabel.font = .systemFont(ofSize: 18, weight: .semibold)
        infoLabel.textAlignment = .center
        
        addressLabel.font = .systemFont(ofSize: 14)
        addressLabel.textAlignment = .center
        addressLabel.textColor = .secondaryLabel
        addressLabel.numberOfLines = 0
        
        mapView.layer.cornerRadius = 12
        mapView.clipsToBounds = true
        
        [imageView, infoLabel, addressLabel, mapView].forEach { view.addSubview($0) }
        
        imageView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(16)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(200)
        }
        infoLabel.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(12)
            make.left.right.equalToSuperview().inset(16)
        }
        addressLabel.snp.makeConstraints { make in
            make.top.equalTo(infoLabel.snp.bottom).offset(6)
            make.left.right.equalToSuperview().inset(16)
        }
        mapView.snp.makeConstraints { make in
            make.top.equalTo(addressLabel.snp.bottom).offset(16)
            make.left.right.equalToSuperview().inset(16)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
    }
    
    private func applyHotel() {
        guard let hotel else { return }
        imageView.image = UIImage(named: hotel.imageName)
        infoLabel.text = hotel.title
        addressLabel.text = hotel.address
        
        let region = MKCoordinateRegion(center: hotel.coordinate,
                                        span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02))
        mapView.setRegion(region, animated: false)
        
        let pin = MKPointAnnotation()
        pin.coordinate = hotel.coordinate
        pin.title = hotel.title
        pin.subtitle = hotel.address
        mapView.addAnnotation(pin)
    }
    
    private func setupTapGesture() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(openFullMap))
        mapView.isUserInteractionEnabled = true
        mapView.addGestureRecognizer(tap)
    }
    
    @objc private func openFullMap() {
        let fullMapVC = FullMapViewController()
        fullMapVC.coordinate = hotel?.coordinate
        fullMapVC.titleText = hotel?.title
        navigationController?.pushViewController(fullMapVC, animated: true)
    }
    
    private func buildWalkingRouteIfPossible() {
        guard let hotel else { return }
        
        mapView.removeOverlays(mapView.overlays)
        
        let applePin = MKPointAnnotation()
        applePin.coordinate = appleCoordinate
        applePin.title = "Apple Park"
        mapView.addAnnotation(applePin)
       
        let req = MKDirections.Request()
        req.source = MKMapItem(placemark: MKPlacemark(coordinate: appleCoordinate))
        req.destination = MKMapItem(placemark: MKPlacemark(coordinate: hotel.coordinate))
        req.transportType = .walking
        req.requestsAlternateRoutes = false
        
        MKDirections(request: req).calculate { [weak self] resp, err in
            guard let self = self else { return }
            if let err = err { print("Directions error:", err.localizedDescription); return }
            guard let route = resp?.routes.first else { return }
            
            self.mapView.addOverlay(route.polyline)
            let padding = UIEdgeInsets(top: 60, left: 40, bottom: 80, right: 40)
            self.mapView.setVisibleMapRect(route.polyline.boundingMapRect,
                                           edgePadding: padding,
                                           animated: true)
        }
    }
    
    func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        guard let polyline = overlay as? MKPolyline else { return MKOverlayRenderer(overlay: overlay) }
        let r = MKPolylineRenderer(polyline: polyline)
        r.lineWidth = 6
        r.strokeColor = .systemBlue
        return r
    }
    
}

