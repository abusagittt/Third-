//
//  SecondViewController.swift
//  Timer
//
//  Created by arkhat on 13.03.2026.
//

import UIKit


class SecondViewController: UIViewController {

    @IBOutlet weak var dataLabel: UILabel!
    @IBOutlet weak var label: UILabel!

    var timer: Timer?
    var time = 60 // Начальное время для таймера (например, 60 сек)

    override func viewDidLoad() {
        super.viewDidLoad()
        

        updateDateTime()
        
   
 
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            self.updateDateTime()
        }
    }


    func updateDateTime() {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy   HH:mm"
        dataLabel.text = formatter.string(from: Date())
    }


    @objc func countTime() {
        if time > 0 {
            time -= 1
            label.text = "\(time)" // Просто выводим секунды в label
        } else {
            timer?.invalidate()
        }
    }

    @IBAction func startTimer(_ sender: Any) {
     
        timer?.invalidate()
        
        // Запускаем обратный отсчет
        timer = Timer.scheduledTimer(timeInterval: 1.0,
                                     target: self,
                                     selector: #selector(countTime),
                                     userInfo: nil,
                                     repeats: true)
    }
}
