import Foundation

struct Transaction: Identifiable {
    var id = UUID()
    var date: Date
    var description: String
    var amount: Double
    
    func formatDateForUI() -> String {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd MMM yyyy"
        
        return dateFormatter.string(from: date)
    }
    
    func formatAmountForUI() -> String {
        return amount.showRoundedDolarValue()
    }
}

extension Double {
    
    // rounds to two decimal places, return string value
    func roundToTwoDecimalsAsString() -> String {
        return String(format: "%.2f", self)
    }
    
    func showRoundedDolarValue() -> String {
        let formatter = NumberFormatter()
               formatter.numberStyle = .currency
//               formatter.currencyCode = "USD"   // or remove to use the current locale's currency
               formatter.maximumFractionDigits = 2
               formatter.minimumFractionDigits = 2
               
               return formatter.string(from: NSNumber(value: self)) ?? "$0.00"
    }
    
}

extension Date {
    var startDateOfMonth: Date {
        guard let date = Calendar.current.date(from: Calendar.current.dateComponents([.year, .month], from: self)) else {
            fatalError("Unable to get start date from date")
        }
        return date
    }

    var endDateOfMonth: Date {
        guard let date = Calendar.current.date(byAdding: DateComponents(month: 1, day: -1), to: self.startDateOfMonth) else {
            fatalError("Unable to get end date from date")
        }
        return date
    }
}

