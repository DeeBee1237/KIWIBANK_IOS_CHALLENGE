//
//  ContentView.swift
//  KBMobileBankingInterviewTest
//
//  Created by Lucan McIver on 21/07/2025.
//

import SwiftUI

// TODO: In a real app, I would really love to standardise the constants we use for colors and
// TODO: fonts, right now there are duplicates for these values
struct ContentView: View {
    
    let transactionApi = TransactionsApiMockImplementation()
    
    @State var transactions: [Transaction] = []
    
    @State var totalIncome: String = ""
    @State var totalExpenses: String = ""
    
    // TODO: maybe make defaults start and end of month respectively ? might be more practical and remove the need/danger of null checking
    @State var startDate: Date = Date().startDateOfMonth // TODO: this creates too many date objects, maybe use a singleton or revise the extension methods created ... will do for now
    @State var endDate: Date =  Date().endDateOfMonth
    
    @State private var dateFilterEnabled = true

    func reloadTransactions() {
        Task {
            transactions = await transactionApi.fetchTransactions(startDate: startDate, endDate: endDate)
            
            totalIncome = transactionApi.getIncome(transactions: transactions)
            totalExpenses = transactionApi.getExpenses(transactions: transactions)
        }
    }
    
    var body: some View {
        VStack {
            
            Text("Transactions")
                .font(.system(size: 30, weight: .heavy, design: .default))
            
            Text("Total Income: \(totalIncome)")
                .foregroundStyle(.green)
                .font(.system(size: 15, weight: .heavy, design: .default))

            Text("Total Expenses: \(totalExpenses)")
                .foregroundStyle(.red)
                .font(.system(size: 15, weight: .heavy, design: .default))


            HStack {
                Toggle("Enable Date Filtering ", isOn: $dateFilterEnabled)
                    .onChange(of: dateFilterEnabled) { _ , _ in
                            startDate = Date().startDateOfMonth
                            endDate = Date().endDateOfMonth
                            reloadTransactions()
                    }
            }
            
            if (dateFilterEnabled) {
                // start and end date here
                HStack {
                    
                    DatePicker(selection: self.$startDate, in: ...Date.now, displayedComponents: .date) {
                        
                        Text("Start Date")
                            .font(.system(size: 12, weight: .medium, design: .default))
                            .foregroundStyle(.gray)
                        
                    }.onChange(of: startDate, perform: { value in
                        reloadTransactions()
                    })
                    
                    DatePicker(selection: self.$endDate, displayedComponents: .date) {
                        
                        Text("End Date")
                            .font(.system(size: 12, weight: .medium, design: .default))
                            .foregroundStyle(.gray)
                        
                    }.onChange(of: endDate, perform: { value in
                        reloadTransactions()
                    })
                }
            }
                
            List {
                ForEach(transactions) { transaction in
                    HStack {
                        
                        Text("\(transaction.formatDateForUI())")
                            .font(.system(size: 12, weight: .medium, design: .default))
                            .foregroundStyle(.gray)

                        Spacer()
                        
                        Text("\(transaction.description)")
                            .font(.system(size: 15, weight: .medium, design: .default))

                        Spacer()
                        
                        Text("\(transaction.formatAmountForUI())")
                            .foregroundStyle(transaction.amount < 0 ? .red : .green)
                            .font(.system(size: 15, weight: .heavy, design: .default))
                    }
                }
            }
            .frame( maxWidth: .infinity)
            .edgesIgnoringSafeArea(.all)
            .listStyle(GroupedListStyle())
            .task {
                reloadTransactions()
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
