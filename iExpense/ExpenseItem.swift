//
//  ExpenseItem.swift
//  iExpense
//
//  Created by Jacob Davis on 8/5/25.
//

import Foundation

struct ExpenseItem: Identifiable, Codable {
    let name: String
    let type: String
    let amount: Double
    var id = UUID()
}

@Observable
class Expenses {
    var items = [ExpenseItem]() {
        didSet {
            if let encoded = try? JSONEncoder().encode(items) {
                UserDefaults.standard.set(encoded, forKey: "Items")
            }
        }
    }
    
    var userPrefferedCurrency: String = "USD" {
        didSet {
            UserDefaults.standard.set(userPrefferedCurrency, forKey: "Currency")
        }
    }
    
    init() {
        if let savedItems = UserDefaults.standard.data(forKey: "Items") {
            if let decodedItems = try? JSONDecoder().decode([ExpenseItem].self, from: savedItems) {
                items = decodedItems
                return
            }
        }
        
        items = []
    }
    
}
