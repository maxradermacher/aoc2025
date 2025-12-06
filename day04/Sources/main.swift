import Foundation

let inputFile = String(data: try! Data(contentsOf: URL(filePath: "day04.txt")), encoding: .utf8)!
let inputLines = inputFile.trimmingCharacters(in: .whitespacesAndNewlines).split(separator: "\n")
let inputGrid = inputLines.map { $0.map { $0 == "@" } }

func countSurrounding(rowIndex: Int, columnIndex: Int, in grid: [[Bool]]) -> Int {
	var result = 0
	for candidateRowIndex in (rowIndex - 1)...(rowIndex + 1) {
		guard grid.indices.contains(candidateRowIndex) else {
			continue
		}
		for candidateColumnIndex in (columnIndex - 1)...(columnIndex + 1) {
			guard grid[candidateRowIndex].indices.contains(candidateColumnIndex) else {
				continue
			}
			if candidateRowIndex == rowIndex, candidateColumnIndex == columnIndex {
				continue
			}
			if grid[candidateRowIndex][candidateColumnIndex] {
				result += 1
			}
		}
	}
	return result
}

func part1() {
	var result = 0
	for (rowIndex, row) in inputGrid.enumerated() {
		for (columnIndex, hasRoll) in row.enumerated() {
			guard hasRoll else {
				continue
			}
			if countSurrounding(rowIndex: rowIndex, columnIndex: columnIndex, in: inputGrid) < 4 {
				result += 1
			}
		}
	}
	print(result)
}

func part2() {
	var result = 0
	var remainingRolls = inputGrid
	while true {
		var removedRollCount = 0
		for rowIndex in remainingRolls.indices {
			for columnIndex in remainingRolls[rowIndex].indices {
				guard remainingRolls[rowIndex][columnIndex] else {
					continue
				}
				if countSurrounding(rowIndex: rowIndex, columnIndex: columnIndex, in: remainingRolls) < 4 {
					remainingRolls[rowIndex][columnIndex] = false
					removedRollCount += 1
				}
			}
		}
		if removedRollCount == 0 {
			break
		}
		result += removedRollCount
	}
	print(result)
}

part1()
part2()
