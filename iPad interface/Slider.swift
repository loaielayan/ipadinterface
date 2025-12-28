//
//  Slider.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class Slider: UISlider {
    override init(frame: CGRect) {
        super.init(frame: frame)
        value = 1
        tintColor = .systemBlue

    }
    
    required init?(coder: NSCoder) { fatalError() }
}
