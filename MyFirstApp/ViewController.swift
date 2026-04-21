//
//  ViewController.swift
//  MyFirstApp
//
//  Created by Quy Hieu Le on 21/4/2026.
//

import UIKit

class ViewController: UIViewController {
    @IBAction func nameEntered(_ sender: Any) {
        print("User typed \(nameField.text!)") //this is the line of code you should add to your project.
        //add this line
        self.performSegue(withIdentifier: "goToSecondScreen", sender: nil)
                                            
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?)
    {
        if segue.identifier == "goToSecondScreen"
        {
            if let secondScreen = segue.destination as? SecondViewController
            {
                secondScreen.nameFromPreviousView = nameField.text!
            }
        }
    }
    
    @IBOutlet var nameField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    


}

