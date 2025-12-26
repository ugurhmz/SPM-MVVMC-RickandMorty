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
    
    private let rmTestView: RMTestView = {
        let view = RMTestView()
        return view
    }()
    
    override public func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(rmTestView)
        rmTestView.snp.makeConstraints { make in
            make.width.height.equalTo(300)
            make.center.equalToSuperview()
        }
       
        print("(1) RMCore servisi tetikleniyor...") // 2. RMCore Paketinden Veri Çekme testi
        RMService.shared.fetchCharacters()
    }
}
