//
//  Country.swift
//  DataManagerApp
//
//  Created by Shamkhal Guliyev on 10.12.25.
//

import Foundation

struct Country: Codable {
    var countryName: String?
    var city: [City]?
}

struct City: Codable {
    let name: String?
    let about: String?
}
