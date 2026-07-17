//
//  Interactor.swift
//  CryptoViper
//
//  Created by İsa Anıl Koca on 8.07.2026.
//

import Foundation

//class protocol
// talks to protocol
//githubdan indirecegimzi verileri burada


protocol AnyInteractor {
    var presenter : AnyPresenter?{get set}
    
    // DÜZELTME: Fonksiyon adı 'donwloadCryptos' idi, yazım hatası düzeltildi -> 'downloadCryptos'
    func downloadCryptos()
}

class CryptoInteractor: AnyInteractor {
    
    // Presenter referansı (opsiyonel)
    var presenter: (any AnyPresenter)?
    // Kripto verilerini indirir ve decode eder
    func downloadCryptos() {
        guard let url = URL (string: "https://raw.githubusercontent.com/atilsamancioglu/K21-JSONDataSet/refs/heads/master/crypto.json") else {
            return print("url hatası") // HATALI URL durumunda erken çıkış
        }
        
        let task = URLSession.shared.dataTask(with: url) { [weak self] (data, response, error) in // DÜZELTME: [weak self] ile yakalama -> retain cycle önleme
            guard let data = data,error == nil else {
                self?.presenter?.interactorDidDownloadCrypto(result: .failure(NetworkError.NetworkFailed)) // Ağ isteği başarısız oldu
                return
            }
            do {
                // DÜZELTME: JSONDecoder.decode statik değildir. Önce bir JSONDecoder örneği oluşturup onunla decode etmeliyiz.
                let decoder = JSONDecoder() // örnek oluşturma
                let cryptos = try decoder.decode([Crypto].self, from: data) // doğru kullanım: instance.decode(...)
                self?.presenter?.interactorDidDownloadCrypto(result: .success(cryptos)) // Başarılı decode -> Presenter'a ilet
            }catch{
                self?.presenter?.interactorDidDownloadCrypto(result: .failure(NetworkError.ParsingFailed)) // JSON parse hatası

                
                
            }
        }
        task.resume()
    }
    
}

