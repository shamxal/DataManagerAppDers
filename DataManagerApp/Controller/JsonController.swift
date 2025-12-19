//
//  JsonController.swift
//  DataManagerApp
//
//  Created by Shamkhal Guliyev on 10.12.25.
//

import UIKit

class JsonController: UIViewController {
    @IBOutlet weak var table: UITableView!
    
    //JSON
    //JSONDecoder: json -> struct
    //JSONEncoder: struct -> json
    
    var items = [Country]()
//    var items = [Department]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        table.delegate = self
        table.dataSource = self
//        view.backgroundColor = .red
        
//        Timer.scheduledTimer(withTimeInterval: 2, repeats: false) { _ in
//            self.getCountryItems()
//        }
        
        getCountryItems()
    }
    
    func getCountryItems() {
        guard let url = Bundle.main.url(forResource: "Country", withExtension: "json") else { return }
//        guard let url = Bundle.main.url(forResource: "Company", withExtension: "json") else { return }
        print(url)
//        guard let data = try? Data(contentsOf: url) else { return }
        do {
            let data = try Data(contentsOf: url)
            //print(data)
            items = try JSONDecoder().decode([Country].self, from: data)
//            let company = try JSONDecoder().decode(Company.self, from: data)
//            title = company.companyName
//            items = company.departments ?? []
            print(items)
            table.reloadData()
        } catch {
            print(error.localizedDescription)
        }
    }
}

extension JsonController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell")
        cell?.textLabel?.text = items[indexPath.row].countryName
//        cell?.textLabel?.text = items[indexPath.row].departmentName
        return cell!
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let controller = storyboard?.instantiateViewController(withIdentifier: "\(CityController.self)") as! CityController
        controller.country = items[indexPath.row]
        navigationController?.show(controller, sender: nil)
    }
}
