import Foundation

let inputFile = String(data: try! Data(contentsOf: URL(filePath: "dayxy.txt")), encoding: .utf8)!
let inputLines = inputFile.trimmingCharacters(in: .whitespaces).split(separator: "\n")

_ = inputLines
