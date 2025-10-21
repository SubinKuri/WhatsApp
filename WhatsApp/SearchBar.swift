import SwiftUI

struct SearchBar: View {
    @State private var searchText: String = ""
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            TextField("Ask Meta AI or Search", text: $searchText)
                .textFieldStyle(PlainTextFieldStyle())
                .autocorrectionDisabled()
            
           
        }
        .padding(10)
        .background(Color(.systemGray6))
        .cornerRadius(25)
        .padding(.horizontal, 10)
    }
}

#Preview {
    SearchBar()
}
