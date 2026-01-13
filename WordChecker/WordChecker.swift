import Foundation

@main
struct WordCheck{
    static func main() throws{
        let check = wordChecker(string: "Купи слона недорго, мы все хотим слона.")
        
        if let check = check{
            print(check)
        }else{
            print("Запрещенных слов не найдено")
        }
    }
}

let badWords: Set<String> = ["лес","магазин","слона"]

enum WordCheckerError: LocalizedError{
    case noWordsToCheck
    case containBadWords
    
    var localizedDescription: String {
        switch self {
        case .noWordsToCheck:
            return "Нет слов для проверки"
        case .containBadWords:
            return "Найдены запрещенные слова"
        }
    }
}

func wordChecker(string: String) -> WordCheckerError? {
    guard !string.isEmpty else { return .noWordsToCheck }
    let words = stringCleaner(string)
    guard let words = words else { return .noWordsToCheck }
    let hasMatch = words.contains{ substring in
        badWords.contains(String(substring))
    }
    guard !hasMatch else { return .containBadWords }
    return nil
}

func stringCleaner(_ string : String) -> [Substring]? {
    let trimmedString = string.trimmingCharacters(in: .whitespacesAndNewlines)
    let cleanedString = trimmedString.components(separatedBy: .punctuationCharacters).joined()
    let words = cleanedString.lowercased().split(whereSeparator: \.isWhitespace)
    guard !words.isEmpty else { return nil }
    return words
}
