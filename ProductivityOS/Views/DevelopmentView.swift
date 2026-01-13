import SwiftUI

struct DevelopmentView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                Text("Coming soon")
                    .font(.title2)
                    .foregroundColor(.secondary)
                Spacer()
            }
            .navigationTitle("Development")
        }
    }
}
