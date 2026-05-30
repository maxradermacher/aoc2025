import Foundation

let inputFile = String(data: try! Data(contentsOf: URL(filePath: "day06.txt")), encoding: .utf8)!
let inputLines = inputFile.trimmingCharacters(in: .whitespacesAndNewlines).split(separator: "\n")
let inputArguments = inputLines.map { $0.split(separator: " ", omittingEmptySubsequences: true) }
let inputValues = inputArguments.dropLast()
let inputOperations = inputArguments.last!

func part1() {
	var result = 0
	for index in inputOperations.indices {
		let op = inputOperations[index]
		let values = inputValues.map { Int($0[index])! }
		switch op {
		case "+": result += values.reduce(into: 0, { $0 += $1 })
		case "*": result += values.reduce(into: 1, { $0 *= $1 })
		default: fatalError()
		}
	}
	print(result)
}

part1()
