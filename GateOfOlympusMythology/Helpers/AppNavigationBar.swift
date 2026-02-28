import SwiftUI

struct AppNavigationBar: View {
    let title: String
    let showBack: Bool

    @Environment(\.dismiss) private var dismiss

    init(title: String, showBack: Bool = false) {
        self.title = title
        self.showBack = showBack
    }

    var body: some View {
        HStack {
            if showBack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(AppColors.textPrimary)
                        .frame(width: 44, height: 44)
                        .background(
                            Circle()
                                .fill(AppColors.cardBackground)
                        )
                }
            } else {
                Color.clear.frame(width: 44, height: 44)
            }

            Spacer()

            Text(title)
                .font(.sfPro(.body, weight: .semibold))
                .foregroundStyle(AppColors.textPrimary)

            Spacer()

            Color.clear.frame(width: 44, height: 44)
        }
        .padding(.horizontal, 20)
        .padding(.top, 4)
    }
}
