//
//  LifeCycleController.swift
//  DataManagerApp
//
//  Created by Shamkhal Guliyev on 19.12.25.
//

import UIKit

class LifeCycleController: UIViewController {

    /*
     Life Cycle
        1. App Life Cycle
        2. ViewController Life Cycle
     */
    
    //#1
    //override func loadView() {}
    
    //#1
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        view.backgroundColor = .orange
    }
    
    //#2
    override func viewWillAppear(_ animated: Bool) {
//        view.backgroundColor = .yellow
    }
    
    //#3
    override func viewDidAppear(_ animated: Bool) {
//        view.backgroundColor = .purple
    }
    
    //#4
    override func viewWillDisappear(_ animated: Bool) {
        
    }
    
    //#5
    override func viewDidDisappear(_ animated: Bool) {
        
    }
    
    //#6
    override func viewDidLayoutSubviews() {
        
    }
    
    //#7
    override func viewWillLayoutSubviews() {
        
    }
}
