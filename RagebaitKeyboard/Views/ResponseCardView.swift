import SwiftUI

struct ResponseCardView: View {
    let response: GeneratedResponse
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Text(response.text)
                .font(.system(size: 16))
                .multilineTextAlignment(.leading)
                .foregroundColor(.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
        }
    }
}
