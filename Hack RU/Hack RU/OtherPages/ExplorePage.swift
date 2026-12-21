import SwiftUI
import GoogleMaps

// UIKit-based map screen
final class ExplorePageVC: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        // Initialize API key from your file (kept exactly the same)
        GMSServices.provideAPIKey(Bundle.main.object(forInfoDictionaryKey: "GMSApiKey") as? String ?? "")  // key comes from Secrets.xcconfig (not committed)

        // Camera centered on RU area by default
        let camera = GMSCameraPosition.camera(withLatitude: 40.5230, longitude: -74.4580, zoom: 13.0)
        let mapView = GMSMapView.map(withFrame: view.bounds, camera: camera)
        mapView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        mapView.settings.compassButton = true
        mapView.settings.myLocationButton = true
        mapView.isMyLocationEnabled = true
        view.addSubview(mapView)

        
    }
}

// SwiftUI wrapper for the UIKit VC
struct ExplorePageRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ExplorePageVC {
        ExplorePageVC()
    }
    func updateUIViewController(_ uiViewController: ExplorePageVC, context: Context) {}
}

// SwiftUI View to use in your TabView
struct ExplorePage: View {
    var body: some View {
        ExplorePageRepresentable()
            .ignoresSafeArea()
    }
}

#Preview("Explore Map") {
    ExplorePage()
}
