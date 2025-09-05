import Cocoa

enum errors: Error{
    case noRoot
    case outOfBounds
}

func returnSqrt(input: Int) throws -> Int {
    if input < 1 || input > 10_000 {
        throw errors.outOfBounds
    }
    
    for i in 1...100 {
        if input == i * i {
            return i
        }
    }
    
    throw errors.noRoot
}

let input = 16

do {
    let result = try returnSqrt(input: input)
    print("\(input) has a square root: \(result)")
} catch errors.outOfBounds {
    print("Number is out of bounds")
} catch errors.noRoot {
    print("This number has no integer root")
}
