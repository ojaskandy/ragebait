import SwiftUI

struct ModeToggleView: View {
    @Binding var selectedMode: ResponseMode

    var body: some View {
        HStack(spacing: 0) {
            modeButton(.nuclear)
            modeButton(.win)
        }
        .background(Color.gray.opacity(0.2))
        .cornerRadius(8)
    }

    private func modeButton(_ mode: ResponseMode) -> some View {
        Button(action: { selectedMode = mode }) {
            Text(mode.displayName)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(selectedMode == mode ? .white : .primary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(selectedMode == mode ? Color.blue : Color.clear)
                .cornerRadius(8)
        }
    }
}
