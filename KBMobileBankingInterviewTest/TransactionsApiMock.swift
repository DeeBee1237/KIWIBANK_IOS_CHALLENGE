import Foundation


protocol TransactionsApiMock {
    //Return transactions list using your preferred async framework if you would like
    func fetchTransactions(startDate: Date, endDate: Date) async -> [Transaction]
    
    func getIncome(transactions: [Transaction]) -> String
    
    func getExpenses(transactions: [Transaction]) -> String
}

class TransactionsApiMockImplementation: TransactionsApiMock {
    
    func getIncome(transactions: [Transaction]) -> String {
        transactions.filter { $0.amount > 0 }.reduce(0) { $0 + $1.amount }.showRoundedDolarValue()
    }
    
    func getExpenses(transactions: [Transaction]) -> String {
        transactions.filter { $0.amount < 0 }.reduce(0) { $0 + $1.amount }.showRoundedDolarValue()
    }
    
    func fetchTransactions(startDate: Date, endDate: Date) async -> [Transaction] {
        
        var transactions = await getTransactions()
        
        transactions = transactions.filter { $0.date >= startDate && $0.date <= endDate }
        
        return transactions

    }
    
}

private func getTransactions() async -> [Transaction] {
    // Simulate a network delay
    try? await Task.sleep(nanoseconds: 2 * 1_000_000_000) // 2 seconds

    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd"

    func createDate(from dateString: String) -> Date {
        guard let date = dateFormatter.date(from: dateString) else {
            fatalError("Failed to parse date string: \(dateString)")
        }
        return date
    }

    return [
        Transaction(date: createDate(from: "2025-08-22"), description: "Restaurant", amount: -35.00),
        Transaction(date: createDate(from: "2025-08-24"), description: "Car Repair", amount: -150.00),
        Transaction(date: createDate(from: "2025-08-11"), description: "Utilities", amount: -150.00),
        Transaction(date: createDate(from: "2025-08-19"), description: "Clothing Store", amount: -100.00),
        Transaction(date: createDate(from: "2025-08-12"), description: "Car Repair", amount: -200.00),
        Transaction(date: createDate(from: "2025-08-13"), description: "Book Purchase", amount: -30.00),
        Transaction(date: createDate(from: "2025-08-14"), description: "Electronics", amount: -500.00),
        Transaction(date: createDate(from: "2025-08-17"), description: "Groceries", amount: -70.00),
        Transaction(date: createDate(from: "2025-08-26"), description: "Electronics", amount: -300.00),
        Transaction(date: createDate(from: "2025-08-18"), description: "Gym Membership", amount: -50.00),
        Transaction(date: createDate(from: "2025-08-01"), description: "Coffee Shop", amount: -15.00),
        Transaction(date: createDate(from: "2025-08-02"), description: "Grocery Store", amount: -75.00),
        Transaction(date: createDate(from: "2025-08-05"), description: "Clothing Store", amount: -120.00),
        Transaction(date: createDate(from: "2025-08-06"), description: "Gym Membership", amount: -50.00),
        Transaction(date: createDate(from: "2025-08-30"), description: "Gym Membership", amount: -50.00),
        Transaction(date: createDate(from: "2025-08-15"), description: "Vacation", amount: -1500.00),
        Transaction(date: createDate(from: "2025-08-07"), description: "Movie Tickets", amount: -30.00),
        Transaction(date: createDate(from: "2025-08-08"), description: "Salary", amount: 2500.00),
        Transaction(date: createDate(from: "2025-08-09"), description: "Groceries", amount: -80.00),
        Transaction(date: createDate(from: "2025-08-23"), description: "Groceries", amount: -90.00),
        Transaction(date: createDate(from: "2025-08-10"), description: "Rent", amount: -1200.00),
        Transaction(date: createDate(from: "2025-08-20"), description: "Movie Tickets", amount: -25.00),
        Transaction(date: createDate(from: "2025-08-21"), description: "Gas Station", amount: -55.00),
        Transaction(date: createDate(from: "2025-08-25"), description: "Utilities", amount: -120.00),
        Transaction(date: createDate(from: "2025-08-27"), description: "Vacation", amount: -1000.00),
        Transaction(date: createDate(from: "2025-08-28"), description: "Restaurant", amount: -45.00),
        Transaction(date: createDate(from: "2025-08-29"), description: "Groceries", amount: -85.00),
        Transaction(date: createDate(from: "2025-08-16"), description: "Restaurant", amount: -40.00),
        Transaction(date: createDate(from: "2025-08-03"), description: "Restaurant", amount: -35.00),
        Transaction(date: createDate(from: "2025-08-04"), description: "Gas Station", amount: -60.00),
    ]
}
