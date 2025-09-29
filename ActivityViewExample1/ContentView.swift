//
    // Project: ActivityViewExample1
    //  File: ContentView.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    
import SwiftUI
import UIKit

// MARK: - UIKit Share Sheet Wrapper
struct ShareSheet: UIViewControllerRepresentable {
    var activityItems: [Any]
    var applicationActivities: [UIActivity]? = nil

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: activityItems,
                                                  applicationActivities: applicationActivities)
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - Enum for Shareable Types
enum ShareType: String, CaseIterable {
    case text, url, image

    var content: [Any] {
        switch self {
        case .text:
            return ["SwiftUI is awesome! 🚀"]
        case .url:
            return [URL(string: "https://developer.apple.com")!]
        case .image:
            if let image = UIImage(systemName: "star.fill") {
                return [image]
            } else {
                return ["Image could not be loaded."]
            }
        }
    }
}

// MARK: - Main View
struct ContentView: View {
    @State private var showShareSheet = false
    @State private var selectedItemToShare: ShareType = .text
    @State private var shareContent: [Any] = ["Hello from SwiftUI 🎉"]

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Picker("What do you want to share?", selection: $selectedItemToShare) {
                    ForEach(ShareType.allCases, id: \.self) { item in
                        Text(item.rawValue.capitalized)
                    }
                }
                .pickerStyle(.segmented)

                Button("Update Share Content") {
                    shareContent = selectedItemToShare.content
                }

                Button(action: {
                    showShareSheet = true
                }) {
                    Label("Share", systemImage: "square.and.arrow.up")
                        .font(.title2)
                        .padding()
                        .background(Color.blue.opacity(0.2))
                        .cornerRadius(10)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Share Something")
            .sheet(isPresented: $showShareSheet) {
                ShareSheet(activityItems: shareContent)
            }
        }
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
