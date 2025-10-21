//
//  FullMapViewController.swift
//  mapViewHomeWork
//
//  Created by Yerman Ibragimuly on 21.10.2025.
//

import UIKit
import SnapKit
import MapKit
import CoreLocation

class FullMapViewController: UIViewController, MKMapViewDelegate {
    
    var coordinate: CLLocationCoordinate2D?
    var titleText: String?
    
    private let mapView = MKMapView()
    
    private let appleCoordinate = CLLocationCoordinate2D(latitude: 37.3349, longitude: -122.0090)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Маршрут пешком"
        view.backgroundColor = .systemBackground
        
        view.addSubview(mapView)
        mapView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        
        mapView.delegate = self
        mapView.showsUserLocation = false
        mapView.isZoomEnabled = true
        mapView.isScrollEnabled = true
        
        setupRoute()
    }
    
    private func setupRoute() {
        guard let hotelCoordinate = coordinate else { return }
        
        let applePin = MKPointAnnotation()
        applePin.coordinate = appleCoordinate
        applePin.title = "Apple Park"
        
        let hotelPin = MKPointAnnotation()
        hotelPin.coordinate = hotelCoordinate
        hotelPin.title = titleText ?? "Отель"
        
        mapView.addAnnotations([applePin, hotelPin])
        
        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: MKPlacemark(coordinate: appleCoordinate))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: hotelCoordinate))
        request.transportType = .walking
        request.requestsAlternateRoutes = false
        
        let directions = MKDirections(request: request)
        directions.calculate { [weak self] response, error in
            guard let self = self else { return }
            if let error = error {
                print("Ошибка маршрута:", error.localizedDescription)
                return
            }
            guard let route = response?.routes.first else { return }
            
            self.mapView.addOverlay(route.polyline)
            self.mapView.setVisibleMapRect(
                route.polyline.boundingMapRect,
                edgePadding: UIEdgeInsets(top: 60, left: 40, bottom: 80, right: 40),
                animated: true
            )
        }
    }
    
    func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        if let polyline = overlay as? MKPolyline {
            let renderer = MKPolylineRenderer(polyline: polyline)
            renderer.strokeColor = .systemBlue
            renderer.lineWidth = 6
            return renderer
        }
        return MKOverlayRenderer()
    }
}
