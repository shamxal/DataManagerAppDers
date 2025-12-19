//
//  CityController.swift
//  DataManagerApp
//
//  Created by Shamkhal Guliyev on 10.12.25.
//

import UIKit

class CityController: UIViewController {
    @IBOutlet weak var table: UITableView!
    
    var country: Country?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        title = country?.countryName
        table.delegate = self
        table.dataSource = self
    }

}

extension CityController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        country?.city?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell")
        cell?.textLabel?.text = country?.city?[indexPath.row].name
        return cell!
    }
}

