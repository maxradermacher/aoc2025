import Foundation

let inputFile = String(data: try! Data(contentsOf: URL(filePath: "day05.txt")), encoding: .utf8)!
let inputSegments = inputFile.trimmingCharacters(in: .whitespacesAndNewlines).split(separator: "\n\n")
let inputRanges = inputSegments.first!.split(separator: "\n")
	.map {
		let bounds = $0.split(separator: "-")
		return (Int(bounds.first!)!...Int(bounds.last!)!)
	}

let availableIngredients = inputSegments.dropFirst().first!.split(separator: "\n")
	.map { Int($0)! }

func mergingOverlappingRanges(in ranges: [ClosedRange<Int>]) -> [ClosedRange<Int>] {
	var results = [ClosedRange<Int>]()
	var currentRange: ClosedRange<Int>?
	for nextRange in ranges.sorted(by: { $0.lowerBound < $1.lowerBound }) {
		if currentRange != nil, nextRange.lowerBound <= (currentRange!.upperBound + 1) {
			let newRange = currentRange!.lowerBound...max(currentRange!.upperBound, nextRange.upperBound)
			currentRange = newRange
			continue
		}
		if let currentRange {
			results.append(currentRange)
		}
		currentRange = nextRange
	}
	if let currentRange {
		results.append(currentRange)
	}
	return results
}

let freshIngredientRanges = mergingOverlappingRanges(in: inputRanges)

func part1() {
	var result = 0
	for ingredient in availableIngredients {
		for freshIngredientRange in freshIngredientRanges {
			if freshIngredientRange.contains(ingredient) {
				result += 1
				break
			}
		}
	}
	print(result)
}

func part2() {
	var result = 0
	for range in freshIngredientRanges {
		result += range.count
	}
	print(result)
}

part1()
part2()
