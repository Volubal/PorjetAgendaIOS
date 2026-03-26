import UIKit

class EvenementsTVC: UITableViewController {
    private var tousLesEvenements: [Evenement] = []
    private var unRefreshControl : UIRefreshControl!

    override func viewDidLoad() {
        super.viewDidLoad()

        //LesEvenements.créerLesEvenements()
        tousLesEvenements = AppDelegate.getTousLesEvenements()

        tableView.reloadData()
        
        unRefreshControl = UIRefreshControl()
        unRefreshControl.attributedTitle =
        NSAttributedString(string :"Glisser pour rafraichir")
         unRefreshControl.addTarget(self, action:
        #selector(EvenementsTVC.rechargerTableView), for:
        UIControl.Event.valueChanged)
        self.tableView.addSubview(self.unRefreshControl)
    }

    @objc func rechargerTableView(){
     self.tousLesEvenements =
    AppDelegate.getTousLesEvenements()
     self.tableView.reloadData()
     self.unRefreshControl.endRefreshing()
     }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tousLesEvenements.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cellEvt", for: indexPath)

        let evt = tousLesEvenements[indexPath.row]
        cell.textLabel?.text = evt.getTitre()
        cell.detailTextLabel?.text = "\(evt.getDebut()) - \(evt.getLieu()) - \(evt.getDuree()) min"

        return cell
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "aﬃcheDetailsSegue" {
            let laCellule = sender as? UITableViewCell
            let index = tableView.indexPath(for: laCellule!)?.row

            let leControlDetail = segue.destination as? DetailsViewController
            let lEvenement = self.tousLesEvenements[index!]

            leControlDetail?.recupEvenement = lEvenement
        }
    }
}
