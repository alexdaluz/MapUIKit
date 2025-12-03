import UIKit
import MapKit

class ViewController: UIViewController {

    @IBOutlet weak var mapView: MKMapView!

    override func viewDidLoad() {
        super.viewDidLoad()
        configureMap()
    }

    private func configureMap() {
        // 1. Coordinates

        // ITEC campus (approx. Amigoland Mall area)
        let itecCoordinate = CLLocationCoordinate2D(
            latitude: 25.9021,
            longitude: -97.5107
        )

        // Main campus – Fort Brown area
        let mainCampusCoordinate = CLLocationCoordinate2D(
            latitude: 25.8986,
            longitude: -97.4919
        )

        // Port Isabel Lighthouse
        let lighthouseCoordinate = CLLocationCoordinate2D(
            latitude: 26.077984,
            longitude: -97.207133
        )

        // SpaceX Starbase launch site
        let spacexCoordinate = CLLocationCoordinate2D(
            latitude: 25.9961684,
            longitude: -97.1536817
        )

        // Gladys Porter Zoo
        let zooCoordinate = CLLocationCoordinate2D(
            latitude: 25.913491,
            longitude: -97.495447
        )

        // Brownsville / South Padre Island International Airport
        let airportCoordinate = CLLocationCoordinate2D(
            latitude: 25.9042,
            longitude: -97.4222
        )

        // Isla Blanca Park on SPI
        let islaBlancaCoordinate = CLLocationCoordinate2D(
            latitude: 26.07174,
            longitude: -97.16025
        )

        // 2. Region that shows EVERYTHING (Brownsville ↔ SPI)
        let centerCoordinate = CLLocationCoordinate2D(
            latitude: 25.96,
            longitude: -97.35
        )

        let span = MKCoordinateSpan(
            latitudeDelta: 0.6,
            longitudeDelta: 0.6
        )

        let region = MKCoordinateRegion(center: centerCoordinate, span: span)
        mapView.setRegion(region, animated: false)

        // 3. Annotations (pins)

        let itecAnnotation = MKPointAnnotation()
        itecAnnotation.coordinate = itecCoordinate
        itecAnnotation.title = "TSC ITEC Center"
        itecAnnotation.subtitle = "Brownsville, TX"

        let mainCampusAnnotation = MKPointAnnotation()
        mainCampusAnnotation.coordinate = mainCampusCoordinate
        mainCampusAnnotation.title = "TSC Main Campus"
        mainCampusAnnotation.subtitle = "Fort Brown, Brownsville, TX"

        let lighthouseAnnotation = MKPointAnnotation()
        lighthouseAnnotation.coordinate = lighthouseCoordinate
        lighthouseAnnotation.title = "Port Isabel Lighthouse"
        lighthouseAnnotation.subtitle = "Port Isabel, TX"

        let spacexAnnotation = MKPointAnnotation()
        spacexAnnotation.coordinate = spacexCoordinate
        spacexAnnotation.title = "SpaceX Starbase"
        spacexAnnotation.subtitle = "Boca Chica, TX"

        let zooAnnotation = MKPointAnnotation()
        zooAnnotation.coordinate = zooCoordinate
        zooAnnotation.title = "Gladys Porter Zoo"
        zooAnnotation.subtitle = "Brownsville, TX"

        let airportAnnotation = MKPointAnnotation()
        airportAnnotation.coordinate = airportCoordinate
        airportAnnotation.title = "BRO Airport"
        airportAnnotation.subtitle = "Brownsville / SPI Intl."

        let islaAnnotation = MKPointAnnotation()
        islaAnnotation.coordinate = islaBlancaCoordinate
        islaAnnotation.title = "Isla Blanca Park"
        islaAnnotation.subtitle = "South Padre Island, TX"

        // 4. Add all pins to the map
        mapView.addAnnotations([
            itecAnnotation,
            mainCampusAnnotation,
            lighthouseAnnotation,
            spacexAnnotation,
            zooAnnotation,
            airportAnnotation,
            islaAnnotation
        ])
    }
}

