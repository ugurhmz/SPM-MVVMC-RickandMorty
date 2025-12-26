//
//  RMHomeViewController.swift
//  RMFeatures
//
//  Created by rico on 26.12.2025.
//

import SnapKit
import RMCore
import RMUI
import UIKit

public class RMHomeViewController: UIViewController {
    
    private let rmTestView: UIView = {
        let view = UIView()
        return view
    }()
    
    override public func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(rmTestView)
        rmTestView.snp.makeConstraints { make in
            make.width.height.equalTo(200)
            make.center.equalToSuperview()
        }
       
        print("RMCore servisi tetikleniyor...") // 2. RMCore Paketinden Veri Çekme testi
        RMService.shared.fetchCharacters()
    }
}
