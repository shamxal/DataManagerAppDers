//
//  RegisterController.swift
//  DataManagerApp
//
//  Created by Shamkhal Guliyev on 17.12.25.
//

import UIKit

class RegisterController: UIViewController {
    @IBOutlet weak var scroll: UIScrollView!
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var surnameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var phoneTextField: UITextField!
    @IBOutlet weak var birthTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var registerButton: UIButton!
    @IBOutlet weak var errorLabel: UILabel!
    
    //FileManager
    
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
    
    private func saveDataToFile() {
        do {
            let data = try JSONEncoder().encode(users)
            try data.write(to: getFilePath())
        } catch {
            print(error.localizedDescription)
        }
    }
    
    @IBAction func registerButtonTapped(_ sender: Any) {
        guard let name = nameTextField.text, !name.isEmpty,
              let surname = surnameTextField.text, !surname.isEmpty,
              let email = emailTextField.text, !email.isEmpty,
              let _ = phoneTextField.text,
              let birth = birthTextField.text, !birth.isEmpty,
              let password = passwordTextField.text else {
            
            errorLabel.text = "Xanalar doğru deyil!"
            errorLabel.textColor = .systemOrange
            return
        }
        errorLabel.text = ""
        
        let user = User(name: name, email: email, password: password)
        users.append(user)
        saveDataToFile()
    }
}
