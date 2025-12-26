//
//  RMTestView.swift
//  RMUI
//
//  Created by rico on 26.12.2025.
//

import UIKit
import SnapKit

public class RMTestView: UIView {
    
    private let label: UILabel = {
       let label = UILabel()
        label.text = "RMUI & Snapkit ~> WORKED 😽"
        label.textColor = .white
        label.textAlignment = .center
        label.numberOfLines = 3
        return label
    }()
    
    public init() {
        super.init(frame: .zero)
        setupUI()
    }
    
    required public init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        self.backgroundColor = .systemBlue
        
        addSubview(label)
        label.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(16)
        }
    }
}

