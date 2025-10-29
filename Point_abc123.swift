import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the given x and y coordinates
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    /// Calculates the distance from this point to another point
    func distance(to other: Point) -> Double {
        let dx = self.x - other.x
        let dy = self.y - other.y
        return sqrt(dx * dx + dy * dy)
    }
    
    /// Returns a new point moved by the specified offsets
    func offset(dx: Double, dy: Double) -> Point {
        return Point(x: self.x + dx, y: self.y + dy)
    }
}

// Example usage:
let origin = Point()
let pointA = Point(x: 3.0, y: 4.0)
let pointB = Point(x: 7.0, y: 1.0)

print("Origin: (\(origin.x), \(origin.y))")
print("Point A: (\(pointA.x), \(pointA.y))")
print("Point B: (\(pointB.x), \(pointB.y))")
print("Distance between A and B: \(pointA.distance(to: pointB))")

let movedPoint = pointA.offset(dx: 2.0, dy: -1.0)
print("Point A moved by (2, -1): (\(movedPoint.x), \(movedPoint.y))")