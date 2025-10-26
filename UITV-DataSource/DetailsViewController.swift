//
//  DetailsViewController.swift
//  UITV-DataSource
//
//  Created by Karim Feki on 24/10/2025.
//

import UIKit
import CoreData

class DetailsViewController: UIViewController {
    
    // var
    var movieTitle: String?
    //var movieDescription: String?
    
    // Widgets
    @IBOutlet weak var movieImage: UIImageView!
    @IBOutlet weak var movieLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        movieLabel.text = movieTitle!
        movieImage.image = UIImage(named: movieTitle!)

        // Do any additional setup after loading the view.
    }
    
    // Functions
    func insertItem() {
        // 3 etapes primordiaux au CRUD
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let managedContext = persistentContainer.viewContext    // [NSManagedObject]
        
        let entityDescription = NSEntityDescription.entity(forEntityName: "Movie", in: managedContext)
        let movie = NSManagedObject(entity: entityDescription!, insertInto: managedContext)
        
        movie.setValue(movieTitle!, forKey: "mName")
        
        do {
            try managedContext.save()
            print("INSERTED SUCCESSFULLY")
        } catch {
            print("FAILED TO INSERT")
        }
    }
    
    // ifExist
    func checkMovie() -> Bool {
        var exist = false
        
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let managedContext = persistentContainer.viewContext    
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Movie")
        let predicate = NSPredicate(format: "mName == %@", movieTitle!)
        fetchRequest.predicate = predicate
        
        do {
            let result = try managedContext.fetch(fetchRequest)
            if result.count > 0 {
                exist = true
            }
        } catch {
            print("FAILED TO INSERT")
        }
        
        return exist
    }
    
    // IBactions
    @IBAction func saveMovie(_ sender: Any) {
        if checkMovie() {
            let alert = UIAlertController(title: "Error", message: "Movie already exist", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .cancel, handler: nil)
            alert.addAction(action)
            self.present(alert, animated: true, completion: nil)
        } else {
            insertItem()
        }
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
