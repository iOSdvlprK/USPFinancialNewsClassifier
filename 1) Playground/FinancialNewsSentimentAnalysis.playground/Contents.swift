import Cocoa
import CreateML
import TabularData

let csvFile = Bundle.main.url(forResource: "all-data", withExtension: "csv")!
var dataFrame = try DataFrame(contentsOfCSVFile: csvFile)

// Force text column to string
dataFrame["text"] = dataFrame["text"].map { String(describing: $0) }

let classifier = try MLTextClassifier(trainingData: dataFrame, textColumn: "text", labelColumn: "sentiment")

let metaData = MLModelMetadata(author: "Joe K.", shortDescription: "Predicts the sentiments associated with financial news", version: "1.0")

try classifier.write(toFile: "/Users/joe/test/FinancialNewsSentimentAnalysis.mlmodel", metadata: metaData)
