//
//  LoginController.swift
//  DataManagerApp
//
//  Created by Shamkhal Guliyev on 17.12.25.
//

import UIKit

class LoginController: UIViewController {
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var loginButton: UIButton!
    @IBOutlet weak var registrationButton: UIButton!
    
    var users = [User]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadDataFromFile()
    }
    
    private func getFilePath() -> URL {
        let urls = FileManager.default.urls(for: .documentDirectory,
                                            in: .userDomainMask)
        let url = urls[0].appendingPathComponent("User.json")
        print(url)
        return url
    }
    
    private func loadDataFromFile() {
        do {
            let data = try Data(contentsOf: getFilePath())
            users = try JSONDecoder().decode([User].self, from: data)
        } catch {
            print(error.localizedDescription)
        }
    }
    
    @IBAction func loginButtonTapped(_ sender: Any) {
        print(users)
        
        if let email = emailTextField.text,
           let password = passwordTextField.text {
            
            
            if users.contains(where: { $0.email == email && $0.password == password }) {
                print("Logged in")
            } else {
                print("user not exist")
            }
        }
    }
    
    @IBAction func registrationButtonTapped(_ sender: Any) {
        let controller = storyboard?.instantiateViewController(withIdentifier: "\(RegisterController.self)") as! RegisterController
        navigationController?.pushViewController(controller, animated: true)        
    }
}
