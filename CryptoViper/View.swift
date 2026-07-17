

import Foundation
import UIKit


// Talks to  -> view presenterle konusacak
//class olacak viewcontroller falan olusturacaz protocol orianted ilerlemeye calısacagız
//Viewcontroller olacak

protocol AnyView {
    
    var presenter : AnyPresenter? { get set }
    
    func update(with cryptos : [Crypto]) // bununla birlikte update et demek
    func update(witn error : String) // ya hata mesajı ya kripto listesi vilerecek
    
}

class CryptoViewController : UIViewController , AnyView,UITableViewDelegate, UITableViewDataSource {
    
    var presenter: AnyPresenter?
    
    var cryptos : [Crypto] = []
    
   
    private let tableView : UITableView = {
        let table = UITableView()
        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        table.isHidden = true
        return table
    }()
    
    private var messageLabel : UILabel {
        let label = UILabel()
        label.isHidden = false
        label.text = "Downloading"
        label.font = UIFont.systemFont(ofSize: 20)
        label.textColor = .black
        label.textAlignment = .center
        return label
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .yellow
        view.addSubview(tableView) // olusturdugumu görüntüleri ekleiyorız
        view.addSubview(messageLabel) // olusturdugumu görüntüleri ekleiyorız

        tableView.delegate = self
        tableView.dataSource = self
        
    }
    override func viewDidLayoutSubviews() { //
        super.viewDidLayoutSubviews()
        tableView.frame = view.bounds // ekran ne kadarsa o kadar olacak
        messageLabel.frame = CGRect (x: view.frame.width / 2 - 100, y: view.frame.height / 2 - 25, width: 200, height: 50) // tam ortaya koymak icin yarılarını cıkarttık
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cryptos.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    return UITableViewCell()
    }
    
    func update(with cryptos: [Crypto]) {
     
        DispatchQueue.main.async{
            self.cryptos = cryptos
            self.messageLabel.isHidden = true
            self.tableView.reloadData()
            self.tableView.isHidden = false
        }
    
        
    }
    
    func update(witn error: String) {
        
    }
    // anyview protokollere uyması icin
    
}
