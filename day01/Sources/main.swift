import Foundation

let inputFile = String(data: try! Data(contentsOf: URL(filePath: "day01.txt")), encoding: .utf8)!
let inputLines = inputFile.trimmingCharacters(in: .whitespaces).split(separator: "\n")

func part1() {
	var position = 50
	var actualPassword = 0
	for line in inputLines {
		let direction = line.first!
		let distance = Int(line.dropFirst())!
		switch direction {
		case "L":
			position += 100 - distance
		case "R":
			position += distance
		default:
			fatalError()
		}
		position %= 100
		if position == 0 {
			actualPassword += 1
		}
	}
	print(actualPassword)
}

func part2() {
	var position = 50
	var actualPassword = 0
	for line in inputLines {
		let direction = line.first!
		let distance = Int(line.dropFirst())!
		switch direction {
		case "L":
			let result = ((100 - position) % 100 + distance).quotientAndRemainder(dividingBy: 100)
			actualPassword += result.quotient
			position = (100 - result.remainder) % 100
		case "R":
			let result = (position + distance).quotientAndRemainder(dividingBy: 100)
			actualPassword += result.quotient
			position = result.remainder
		default:
			fatalError()
		}
	}
	print(actualPassword)
}

part1()
part2()
