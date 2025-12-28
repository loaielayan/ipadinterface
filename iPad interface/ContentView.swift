//
//  ContentView.swift
//  iPad interface
//
//  Created by Loai Elayan on 12/26/25.
//

import UIKit

class ContentView: UIView {

    override init(frame: CGRect) {
           super.init(frame: frame)

           backgroundColor = .clear

           let topBar = TopBarView()
           let videoWall = VideoWallView()
           let sources = SourcesRow()

           [topBar, videoWall, sources].forEach {
               $0.translatesAutoresizingMaskIntoConstraints = false
               addSubview($0)
           }

           NSLayoutConstraint.activate([

               // Top bar
               topBar.topAnchor.constraint(equalTo: topAnchor),
               topBar.leadingAnchor.constraint(equalTo: leadingAnchor),
               topBar.trailingAnchor.constraint(equalTo: trailingAnchor),
               topBar.heightAnchor.constraint(equalToConstant: 56),

               // Video wall
               videoWall.topAnchor.constraint(equalTo: topBar.bottomAnchor, constant: 16),
               videoWall.leadingAnchor.constraint(equalTo: leadingAnchor),
               videoWall.trailingAnchor.constraint(equalTo: trailingAnchor),
               videoWall.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.6),

               // Sources
               sources.topAnchor.constraint(equalTo: videoWall.bottomAnchor, constant: 16),
               sources.leadingAnchor.constraint(equalTo: leadingAnchor),
               sources.trailingAnchor.constraint(equalTo: trailingAnchor),
               sources.bottomAnchor.constraint(equalTo: bottomAnchor)
           ])
       }

       required init?(coder: NSCoder) { fatalError() }
}
