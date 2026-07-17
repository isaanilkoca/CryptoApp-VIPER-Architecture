

import Foundation
import UIKit

// Class olacak protocol kullanacagız
//Entry pointi belirtmemiz gerekecek baslangıc noktasını yani

typealias EntryPoint = AnyView & UIViewController


protocol AnyRouter { // genel olarak bu adlandırma kullanılır
    var entry : EntryPoint? {get}
    
    static func startExecution() -> AnyRouter // PROTOCOL döndürecek
}

class CryptoRouter : AnyRouter { // protocol avantajları bir fonk yazacaksak değişken olusacaksa protocol iiçerisinde kullanıp birden fazla sınıf içerisine verebiliyoruz bunlar zorunlu degil protocol orianted calısmak gerekiyor
    
    var entry: EntryPoint?
    
    static func startExecution() -> any AnyRouter { // içerisini burada doldurmamız gerekiyor
        
        let router = CryptoRouter()
        
        var view : AnyView = CryptoViewController()
        var presenter : AnyPresenter = CryptoPresenter()
        var interactor : AnyInteractor = CryptoInteractor()
       
        view.presenter = presenter
        
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        
        router.entry = view as? EntryPoint // ENTRY point olarak cast etmemiz gerekiyor
        
        return router
    }
    
}
