//
//  Presenter.swift
//  CryptoViper
//
//  Created by İsa Anıl Koca on 8.07.2026.
//

import Foundation

//Class protocol işleri hallettigimiz herkesle konusan talks to interactar router view ile konusacak

enum NetworkError : Error {
    case NetworkFailed
    case ParsingFailed
}
protocol AnyPresenter {
    
    var router : AnyRouter? {get set} // sadece okunacaksa get hem okunup hem degeri değişecekse  set
    var interactor : AnyInteractor? {get set}
    var view : AnyView? {get set}
    
    
    func interactorDidDownloadCrypto(result : Result<[Crypto],Error>) // basarılı ise kriptoplar yoksa hata gelecek
}


class CryptoPresenter : AnyPresenter {
    var router: (any AnyRouter)?
    
    var interactor: (any AnyInteractor)?
    
    var view: (any AnyView)?
    
    func interactorDidDownloadCrypto(result: Result<[Crypto], any Error>) {
       switch result {
       case .success(let cryptos):
           // view update
           print("update")
       case . failure(let error):
           //view.updatre error
           print("error")
        }
    }
    
    
    
}
