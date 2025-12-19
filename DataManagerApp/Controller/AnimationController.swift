//
//  AnimationController.swift
//  DataManagerApp
//
//  Created by Shamkhal Guliyev on 12.12.25.
//

import UIKit

class AnimationController: UIViewController {
    @IBOutlet private weak var animationView: UIView!
    @IBOutlet private weak var leadingConstraint: NSLayoutConstraint!
    @IBOutlet private weak var widthConstraint: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        animateView()
    }
    
    private func animateView() {
        UIView.animate(withDuration: 1.5) {
            self.leadingConstraint.constant = self.view.frame.width - self.widthConstraint.constant
            self.view.layoutIfNeeded()
        } completion: { _ in
            UIView.animate(withDuration: 1.5) {
                self.leadingConstraint.constant = 0
                self.view.layoutIfNeeded()
            } completion: { _ in
                UIView.animate(withDuration: 1.5) {
                    self.animationView.alpha = 0
                    self.view.layoutIfNeeded()
                } completion: { _ in }
            }

        }

    }

}
