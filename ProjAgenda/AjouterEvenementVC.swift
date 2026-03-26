//
//  AjouterEvenementVC.swift
//  ProjAgenda
//
//  Created by etudiant on 24/03/2026.
//

import UIKit

class AjouterEvenementVC: UIViewController {

    @IBOutlet weak var titreTF: UITextField!
    
    @IBOutlet weak var lieuTF: UITextField!
    
    @IBOutlet weak var debutTF: UITextField!
    
    @IBOutlet weak var dureeTF: UITextField!
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func tapSurAnnuler(_ sender: Any) {
        titreTF.text = ""
        lieuTF.text = ""
        debutTF.text = ""
        dureeTF.text = ""
    }
    
    
    @IBAction func tapSurAjouter(_ sender: Any) {
        let titre = titreTF.text!
        let lieu = lieuTF.text!
        let debut = debutTF.text!
        let duree = Int(dureeTF.text!)!

        let newEvenement = Evenement(titre, lieu, debut, duree)
        AppDelegate.ajouterEvenement(newEvenement)
    }
    
    
    
    
    @IBAction func tapSurSauvegarder(_ sender: Any) {
        var tableEvenement : [Evenement]
        tableEvenement = AppDelegate.getTousLesEvenements()
        LesEvenements.ecritureJSON(tableEvenement)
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
