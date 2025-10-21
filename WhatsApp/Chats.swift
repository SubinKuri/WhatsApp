import SwiftUI

struct Chats: View {
    @State private var showOptions = false
    @State private var showMenu = false
    @State private var showCamera = false
    @State private var showQRScanner = false
    @State private var capturedImage: UIImage?

    var body: some View {
        VStack(spacing: 15) {

            HStack {
                Text("WhatsApp")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.green)

                Spacer()

                HStack(spacing: 18) {
                    Button {
                        showQRScanner = true
                    } label: {
                        Image(systemName: "qrcode.viewfinder")
                    }
                    Button {
                        showCamera = true
                    } label: {
                        Image(systemName: "camera")
                    }

                    Button {
                        showMenu.toggle()
                    } label: {
                        Image(systemName: "ellipsis")
                            .font(.title2)
                    }
                    .confirmationDialog("Menu", isPresented: $showMenu, titleVisibility: .hidden) {
                        Button("New group") {}
                        Button("New community") { }
                        Button("New broadcast") { }
                        Button("Linked devices") { }
                        Button("Starred") { }
                        Button("Payments") { }
                        Button("Read all") { }
                        Button("Settings") { }
                        // Button("Cancel", role: .cancel) { }
                    }
                }
                .foregroundColor(.black)
                .fontWeight(.regular)
            }
            .padding(.horizontal)
            .padding(.top, 8)

            SearchBar()
                .frame(height: 40)
                .padding(.horizontal)

            
            if let image = capturedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 120)
                    .clipped()
                    .cornerRadius(10)
                    .padding(.horizontal)
            }

            All()
            ChatListView()
                .overlay(alignment: .bottomTrailing) {
                    Meta()
                }
                .padding()
        }
      
        .fullScreenCover(isPresented: $showCamera) {
            CameraView(image: $capturedImage)
            
            
        }
        .fullScreenCover(isPresented: $showQRScanner) {
                   QRScannerView(showQRScanner: $showQRScanner)
               }
    }
}

#Preview {
    Chats()
}
