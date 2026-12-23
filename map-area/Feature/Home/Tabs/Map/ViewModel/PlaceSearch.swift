//
//  PlaceSearch.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import Observation

@Observable
final class PlaceSearch: NSObject, MKLocalSearchCompleterDelegate {
    private(set) var places: [MKLocalSearchCompletion] = []
    private let completer = MKLocalSearchCompleter()

    override init() {
        super.init()
        completer.delegate = self
        /// without .query, its rows are only words and not a place to move to
        completer.resultTypes = [.address, .pointOfInterest]
    }

    func find(_ text: String, near rect: MKMapRect?) {
        if let rect { completer.region = MKCoordinateRegion(rect) }
        completer.queryFragment = text
        if text.isEmpty { places = [] }
    }

    func completerDidUpdateResults(_ completer: MKLocalSearchCompleter) {
        places = completer.queryFragment.isEmpty ? [] : completer.results
    }
}
