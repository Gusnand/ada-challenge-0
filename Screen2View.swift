import SwiftUI

struct Screen2View: View {
  @State private var name = ""
  @State private var price: Int?
  @State private var qty: Int?
  @State private var category = ""
  @State private var date = Date()

  @Binding var expenses: [SpendingItem]

  @Environment(\.dismiss) var dismiss

  var body: some View {
    Form {
      Section("Name") {
        TextField("Type here", text: $name)
      }
      Section("Price") {
        HStack {
          TextField("Type here", value: $price, format: .number).keyboardType(.numberPad)
          Spacer()
          Text("IDR").foregroundStyle(.tertiary)
        }
      }
      Section("Qty") {
        HStack {
          TextField("Type here", value: $qty, format: .number).keyboardType(.numberPad)
        }
      }
      Section("Category") {
        HStack {
          Picker("Choose category", selection: $category) {
            Text("Food & Beverage").tag("Food")
            Text("Things").tag("Things")
            Text("Entertainment").tag("Entertainment")
            Text("Insurance").tag("Insurance")
          }.foregroundStyle(.tertiary)
        }
      }
      Section("Date") {
        HStack {
          DatePicker("Choose your date", selection: $date, displayedComponents: .date).foregroundStyle(.tertiary).datePickerStyle(.compact)
        }
      }
    }.navigationTitle("Add Spending").toolbarTitleDisplayMode(.inline).navigationBarBackButtonHidden(true)
      .toolbar {
        ToolbarItem(placement: .navigationBarLeading) {
          Button(action: {
            dismiss()
          }) {
            Image(systemName: "chevron.left").font(.system(size: 16, weight: .semibold))
          }
        }

        ToolbarItem(placement: .navigationBarTrailing) {
          HStack(spacing: 15) {
            Button(action: {
              print("Delete")
              name = "" // this will emptying the form
              price = nil
              qty = nil
              category = ""
              date = Date()
            }) {
              Image(systemName: "trash").font(.system(size: 16, weight: .semibold))
            }

            Button(action: {
              let formatter = DateFormatter()
              formatter.dateStyle = .medium
              formatter.timeStyle = .none
              let dateString = formatter.string(from: date)

              let newItem = SpendingItem(
                name: name,
                price: price ?? 0,
                qty: qty ?? 1,
                category: category,
                date: dateString
              )
              expenses.append(newItem)
              print("Data Disimpan")
              dismiss()
            }) {
              Image(systemName: "checkmark").font(.system(size: 16, weight: .semibold))
            }
          }.padding(10)
        }
      }
      .preferredColorScheme(.dark)
  }
}

#Preview {
  NavigationStack {
    Screen2View(expenses: .constant([]))
  }
}
