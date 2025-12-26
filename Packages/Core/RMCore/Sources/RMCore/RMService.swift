//
//  RMService.swift
//  RMCore
//
//  Created by rico on 26.12.2025.
//

import Foundation
import Alamofire

// 'final': Bu sınıftan başka sınıf türetilemez (Swift 6 standardı).
// '@unchecked Sendable': Derleyiciye "Merak etme, thread güvenliği bende" diyoruz.
public final class RMService: @unchecked Sendable {
    
    public static let shared = RMService()
    private init() {}
    
    public func fetchCharacters() {
        let url = "https://rickandmortyapi.com/api/character"
        print("(2) [RMCore] İstek atılıyor: \(url)")
        
        AF.request(url).responseDecodable(of: RMCharacterResponse.self) { response in
            switch response.result {
            case .success(let data):
                print("✅ [RMCore] BAŞARILI! Toplam \(data.results.count) karakter çekildi.")
                if let first = data.results.first {
                    print("Örnek Karakter: \(first.name)")
                }
            case .failure(let error):
                print("❌ [RMCore] HATA: \(error.localizedDescription)")
            }
        }
    }
}
