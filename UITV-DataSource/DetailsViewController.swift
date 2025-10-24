//
//  DetailsViewController.swift
//  UITV-DataSource
//
//  Created by Karim Feki on 24/10/2025.
//

import UIKit

class DetailsViewController: UIViewController {
    
    //var
    var movieTitle: String?
    
    // Widgets
    @IBOutlet weak var movieImage: UIImageView!
    @IBOutlet weak var movieLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        movieLabel.text = movieTitle!
        movieImage.image = UIImage(named: movieTitle!)

        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
