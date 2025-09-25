//
//  SupportClasses.swift
//  4_3_Lesson
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import UIKit

class CustomButton: UIButton {
    
    init(symbol: String,
         fontSize: CGFloat = 100,
         fontWeight: UIFont.Weight = .thin,
         textColor: UIColor = .vividRed,
         backgroundColor: UIColor = .darkGray,
         cornerRadius: CGFloat = 15,
         roundedCorners: CACornerMask = [.layerMinXMinYCorner, .layerMinXMaxYCorner]) {
        
        super.init(frame: .zero)
        
        setupButton(symbol: symbol,
                    fontSize: fontSize,
                    fontWeight: fontWeight,
                    textColor: textColor,
                    backgroundColor: backgroundColor,
                    cornerRadius: cornerRadius,
                    roundedCorners: roundedCorners)
        addTouchAnimations()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

    private func setupButton(symbol: String,
                             fontSize: CGFloat,
                             fontWeight: UIFont.Weight,
                             textColor: UIColor,
                             backgroundColor: UIColor,
                             cornerRadius: CGFloat,
                             roundedCorners: CACornerMask) {
        

        setTitle(symbol, for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: fontSize, weight: fontWeight)
        setTitleColor(textColor, for: .normal)
        self.backgroundColor = backgroundColor
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = cornerRadius
        layer.maskedCorners = roundedCorners
        layer.masksToBounds = true
    }
    
    private func addTouchAnimations() {
        addTarget(self, action: #selector(animateDown), for: [.touchDown, .touchDragEnter])
        addTarget(self, action: #selector(animateUp), for: [.touchUpInside, .touchDragExit, .touchCancel])
    }
    
    @objc private func animateDown() {
        UIView.animate(withDuration: 0.2) {
            self.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }
    }
    @objc private func animateUp() {
        UIView.animate(withDuration: 0.1) {
            self.transform = .identity
        }
    }
    
}
