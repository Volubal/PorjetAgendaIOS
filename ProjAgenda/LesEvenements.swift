//
//  LesEvenements.swift
//  ProjAgenda
//
//  Created by etudiant on 25/02/2026.
//
import Foundation

class LesEvenements {
    private static var tab : [Evenement]=[]
    public static func getTous() ->[Evenement]{
        return LesEvenements.tab
    }
    public static func créerLesEvenements(){
        let e1 = Evenement("Petit dejeuner", "atrium",  "09:00", 30)
        let e2 = Evenement("Programmez votre avenir", "amphi", "10:00", 60)
        let e3 = Evenement("Avec classe!", "amphi", "12:00", 60)
        let e4 = Evenement("Dejeuner", "atrium", "13:10", 120)
        
        tab.append(e1)
        tab.append(e2)
        tab.append(e3)
        tab.append(e4)
        //Création des objets de la classe Evénements puis ajout
        //dans la variable de classe tab
    }
    public static func ecritureJSON(_ toutLesEvenements : [Evenement]){
        let leFileManager = FileManager.default
        let tabUrsDocument = leFileManager.urls(for: .documentDirectory, in: .userDomainMask)
        let urlRepDocument = tabUrsDocument.first!
        let urlFic = urlRepDocument.appendingPathComponent("Evenement.json")
        //Instanciation de l'objet et encodage des objets en JSON
        let objJSONEncodeur = JSONEncoder()
        let donneeAsauvegarderEnJSON = try? objJSONEncodeur.encode(toutLesEvenements)
        // Création du fichier et écriture dans le fichier de des donneesAsauvegarderEnJSON
        leFileManager.createFile(atPath: urlFic.path, contents: donneeAsauvegarderEnJSON, attributes: nil)
        exit (0)
    }
    public static func chargementJSON()-> [Evenement]{
        var tousLesEvenements: [Evenement] = []
        let url =
        FileManager.default.urls(for: .documentDirectory,in: .userDomainMask).first!.appendingPathComponent("Evenement.json")
        if FileManager.default.fileExists(atPath: url.path){
            tousLesEvenements = loadJSON(uneURL : url)!
        } else {
            print("Le fichier n'existe pas")
        }
        return tousLesEvenements
    }
    
    public static func loadJSON (uneURL : URL) -> [Evenement]?{
        
        do {
            let data = try Data(contentsOf: uneURL)
            let decoder = JSONDecoder()
            let lesEvenementsDecodes = try decoder.decode( [Evenement].self, from: data)
            return lesEvenementsDecodes
        } catch {
            print ("error: |error)")
        }
        return nil
    }
}
