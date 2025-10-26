//
//  ViewController.swift
//  UITV-DataSource
//
//  Created by Karim Feki on 24/10/2025.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    var data = ["Breaking Bad", "Better Call Saul", "The Dark Knight", "Spider-Man No Way Home", "Skyfall", "Intersteller", "Avengers Endgame"]
    
    /* func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    } */
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count // return data length
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "mCell")
        let contentView = cell?.contentView
        
        let label = contentView?.viewWithTag(1) as! UILabel
        let imageView = contentView?.viewWithTag(2) as! UIImageView
        
        label.text = data[indexPath.row]
        imageView.image = UIImage(named: data[indexPath.row])
        
        return cell!
    }
    
    // Cell OnClickListner
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let movie = data[indexPath.row]
        performSegue(withIdentifier: "mSegue", sender: movie)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "mSegue" {
            let movie = sender as! String
            let destination = segue.destination as! DetailsViewController
            
            destination.movieTitle = movie
        }
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

