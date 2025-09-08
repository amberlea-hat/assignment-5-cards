//
//  Shapes.swift
//  Cards
//
//  Created by Amber Hatfield on 9/11/25.
//

import SwiftUI

enum Shapes{
    static let shapes: [AnyShape] = [
        AnyShape(Circle()),
        AnyShape(Rectangle()),
        AnyShape(Cone()),
        AnyShape(Lens()),
        AnyShape(Triangle()),
        AnyShape(Rhombus()),
        AnyShape(Diamond())
    ]
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        let width = rect.width
        let height = rect.height
        var path = Path()
        path.addLines([
            CGPoint(
                x: width * 0.13,
                y: height * 0.2
            ),
            CGPoint(
                x: width * 0.87,
                y: height * 0.47
            ),
            CGPoint(
                x: width * 0.4,
                y: height * 0.93
            ),
        ])
        path.closeSubpath()
        
        return path
    }
}

struct Cone: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let radius = min(rect.midX, rect.midY)
        path.addArc(
            center: CGPoint(
                x: rect.midX,
                y: rect.midY
            ),
            radius: radius,
            startAngle: Angle(degrees: 0),
            endAngle: Angle(degrees: 180),
            clockwise:true
        )
        path.addLine(to: CGPoint(
            x: rect.midX,
            y: rect.height)
        )
        path.addLine(to: CGPoint(
            x: rect.midX + radius,
            y: rect.midY))
        path.closeSubpath()
        
        return path
    }
}

struct Lens: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(
            x: 0,
            y: rect.midY)
        )
        path.addQuadCurve(to: CGPoint(
            x: rect.width,
            y: rect.midY
        ), control: CGPoint(
            x: rect.midX,
            y: 0)
        )
        path.addQuadCurve(to: CGPoint(
            x: 0,
            y: rect.midY
        ), control: CGPoint(
            x: rect.midX,
            y: rect.height)
        )
        path.closeSubpath()
        
        return path
    }
}
    
struct Rhombus: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            
            let width = rect.width
            let height = rect.height
            
            path.addLines([
                CGPoint(
                    x: width * 0.7,
                    y: 0
                ),
                CGPoint(
                    x: width,
                    y: height * 0.5
                ),
                CGPoint(
                    x: width * 0.3,
                    y: height
                ),
                CGPoint(
                    x: 0,
                    y: height * 0.5
                ),
            ])
            path.closeSubpath()
        }
    }
}

struct Diamond: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            
            let width = rect.width
            let height = rect.height
            
            path.addLines([
                CGPoint(
                    x: width / 2,
                    y: 0
                ),
                CGPoint(
                    x: width,
                    y: height / 2
                ),
                CGPoint(
                    x: width / 2,
                    y: height
                ),
                CGPoint(
                    x: 0,
                    y: height / 2
                ),
            ])
            path.closeSubpath()
        }
    }
}


#Preview() {
    Diamond()
        .background(Color.yellow)
        .padding(5)
}
