//
//  ViewController.swift
//  LifeCounter
//
//  Created by 8888 on 1/29/26.
//

import UIKit

class ViewController: UIViewController {
    
    // MARK: - Outlets
        @IBOutlet weak var player1LifeLabel: UILabel!
        @IBOutlet weak var player2LifeLabel: UILabel!
        @IBOutlet weak var resultLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Hide result label at launch
                resultLabel.isHidden = true
        
    }
    
    // MARK: - Actions
        @IBAction func lifeButtonPressed(_ sender: UIButton) {

            /*
             Button tag rules:
             Player 1:
               +1  ->  1
               -1  -> -1
               +5  ->  5
               -5  -> -5

             Player 2:
               +1  ->  101
               -1  -> -101
               +5  ->  105
               -5  -> -105
            */

            let tag = sender.tag

            let targetLabel: UILabel
            let delta: Int
            let loserName: String

            if abs(tag) >= 100 {
                // Player 2
                targetLabel = player2LifeLabel
                delta = tag > 0 ? tag - 100 : tag + 100
                loserName = "Player 2"
            } else {
                // Player 1
                targetLabel = player1LifeLabel
                delta = tag
                loserName = "Player 1"
            }

            let currentLife = Int(targetLabel.text ?? "20") ?? 20
            let newLife = currentLife + delta
            targetLabel.text = "\(newLife)"

            if newLife <= 0 {
                resultLabel.text = "\(loserName) LOSES!"
                resultLabel.isHidden = false
            }
        }
    }

