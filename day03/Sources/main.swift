import Foundation

let inputFile = String(data: try! Data(contentsOf: URL(filePath: "day03.txt")), encoding: .utf8)!
let inputLines = inputFile.trimmingCharacters(in: .whitespacesAndNewlines).split(separator: "\n")

extension Collection where Element: Comparable {
	func firstMaxIndex() -> Self.Index? {
		var result: Self.Index?
		var maxValue: Element?
		for index in self.indices {
			if maxValue == nil || self[index] > maxValue! {
				maxValue = self[index]
				result = index
			}
		}
		return result
	}
}

func part1() {
	var total = 0
	for line in inputLines {
		let joltages = line.map { Int(String($0))! }
		let d1Index = joltages.dropLast().firstMaxIndex()!
		let d2Index = joltages[(d1Index + 1)...].firstMaxIndex()!
		total += joltages[d1Index]*10 + joltages[d2Index]
	}
	print(total)
}

func part2(batteryCount: Int) {
	var total = 0
	for line in inputLines {
		let batteries = line.map { Int(String($0))! }
		var joltage = 0
		var remainingBatteries = batteries[...]
		for suffixLength in (0..<batteryCount).reversed() {
			let index = remainingBatteries.dropLast(suffixLength).firstMaxIndex()!
			joltage *= 10
			joltage += remainingBatteries[index]
			remainingBatteries = remainingBatteries[(index + 1)...]
		}
		total += joltage
	}
	print(total)
}

part1()
part2(batteryCount: 2)
part2(batteryCount: 12)
