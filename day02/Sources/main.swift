import Foundation

let inputFile = String(data: try! Data(contentsOf: URL(filePath: "day02.txt")), encoding: .utf8)!
let inputRanges = inputFile
	.trimmingCharacters(in: .whitespacesAndNewlines)
	.split(separator: ",")
	.map {
		let bounds = $0.split(separator: "-")
		return (Int(bounds.first!)!...Int(bounds.last!)!)
	}
	.sorted(by: { $0.lowerBound < $1.lowerBound })

struct RepeatedValueIterator {
	let repeatCount: Int

	var value = 1
	var magnitude = 10

	mutating func next() -> Int {
		if value >= magnitude {
			magnitude *= 10
		}
		var result = value
		for _ in 1..<repeatCount {
			result *= magnitude
			result += value
		}
		value += 1
		return result
	}
}

func part1() {
	var iterator = RepeatedValueIterator(repeatCount: 2)
	var remainingRanges = inputRanges[...]
	var result = 0
	while true {
		let repeatedValue = iterator.next()
		let candidateRangeIndex = remainingRanges.firstIndex(where: {
			return repeatedValue <= $0.upperBound
		})
		guard let candidateRangeIndex else {
			break
		}
		if remainingRanges[candidateRangeIndex].lowerBound <= repeatedValue {
			result += repeatedValue
		}
		remainingRanges = remainingRanges[candidateRangeIndex...]
	}
	print(result)
}

func part2() {
	var invalidIds = Set<Int>()
	for repeatCount in [2, 3, 5, 7] {
		var remainingRanges = inputRanges[...]
		var iterator = RepeatedValueIterator(repeatCount: repeatCount)
		while true {
			let repeatedValue = iterator.next()
			let candidateRangeIndex = remainingRanges.firstIndex(where: {
				return repeatedValue <= $0.upperBound
			})
			guard let candidateRangeIndex else {
				break
			}
			if remainingRanges[candidateRangeIndex].lowerBound <= repeatedValue {
				invalidIds.insert(repeatedValue)
			}
			remainingRanges = remainingRanges[candidateRangeIndex...]
		}
	}
	print(invalidIds.reduce(into: 0, { $0 += $1 }))
}

part1()
part2()
