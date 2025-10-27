//
//  ContentView.swift
//  SPM
//
//  Created by Yerman Ibragimuly on 25.10.2025.
//

import SwiftUI

struct ContentView: View {
    
    @State private var fruits: [Fruits] = []
    
    var body: some View {
        NavigationView {
            NavigationStack {
                List {
                    ForEach(fruits) { fruit in
                        NavigationLink(destination: NutritionsView(nutririonsInfo: fruit)) {
                            Text(fruit.name)
                        }
                    }
                }
            } .onAppear() {
                fetchFruits()
            }
        }
    }
    func fetchFruits() {
        guard let url = URL(string: "https://www.fruityvice.com/api/fruit/all") else {
            print("Неправильный URL")
            return
        }
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error {
                print("Ошибка: \(error)")
                return
            }
            guard let data = data else {
                print("Нет данных")
                return
            }
            do {
                let decodedResponse = try JSONDecoder().decode([Fruits].self, from: data)
                self.fruits = decodedResponse
            } catch {
                print(error.localizedDescription)
            }
        }.resume()
    }
}


#Preview {
    ContentView()
}
