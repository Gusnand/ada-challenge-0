import SwiftUI

struct SpendingItem: Identifiable {
  let id = UUID()
  var name: String
  var price: Int
  var qty: Int
  var category: String
  var date: String

  var totalAmount: Int {
    return price * qty
  }
}

struct Screen1View: View {
  @State private var expenses: [SpendingItem] = []

  var body: some View {
    NavigationStack {
      List {
        ForEach(expenses) { item in
          HStack {
            VStack(alignment: .leading) {
              Text(item.name).foregroundStyle(.primary)
              Text("\(item.qty) x @ \(item.price)").font(.caption).foregroundStyle(.tertiary)
            }
            Spacer()
            Text("\(item.totalAmount)").foregroundStyle(.secondary)
          }
        }
      }.listStyle(.insetGrouped).navigationTitle("iSpend")
        .overlay {
          if expenses.isEmpty {
            ContentUnavailableView {
              Label {
                Text("No data here")
              } icon: {
                Text("😭").font(.system(size: 60))
              }
            } description: {
              Text("Click + button to add your spending")
            }
          }
        }

        .toolbar {
          ToolbarItem(placement: .navigationBarTrailing) {
            NavigationLink(destination: Screen2View(expenses: $expenses)) {
              Image(systemName: "plus.circle.fill")
            }
          }
        }
    }.preferredColorScheme(.dark)
  }
}

#Preview {
  Screen1View()
}
