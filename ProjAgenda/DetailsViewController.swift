//
//  DetailsViewController.swift
//  ProjAgenda
//
//  Created by etudiant on 05/03/2026.
//

import UIKit

class DetailsViewController: UIViewController {

    @IBOutlet var LabelTitre: UILabel!
    @IBOutlet var LabelDuree: UILabel!
    @IBOutlet var LabelDebut: UILabel!
    @IBOutlet var LabelLieu: UILabel!
    @IBOutlet var LabelDescription: UILabel!
    
    public var recupEvenement : Evenement!
    
    override func viewDidLoad() {
        super.viewDidLoad()
            LabelTitre.text = recupEvenement.getTitre()
            LabelDuree.text = String(recupEvenement.getDuree())
            LabelDebut.text = recupEvenement.getDebut()
            LabelLieu.text = recupEvenement.getLieu()
            LabelDescription.text = recupEvenement.getDescription()
        }
        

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
