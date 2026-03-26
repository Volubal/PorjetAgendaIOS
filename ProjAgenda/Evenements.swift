import Foundation

class Evenement : Codable {
    private var titre: String
    private var lieu: String
    private var debut: String
    private var duree: Int
    private var description: String

    public init(_ leTitre: String,_ leLieu: String,_ leDebut: String,_ laDuree: Int) {
        self.titre = leTitre
        self.lieu = leLieu
        self.debut = leDebut
        self.duree = laDuree
        self.description = "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
    }

    public func getTitre() -> String {
        return self.titre
    }

    public func getLieu() -> String {
        return self.lieu
    }

    public func getDebut() -> String {
        return self.debut
    }

    public func getDuree() -> Int {
        return self.duree
    }

    public func getDescription() -> String {
        return self.description
    }
}
