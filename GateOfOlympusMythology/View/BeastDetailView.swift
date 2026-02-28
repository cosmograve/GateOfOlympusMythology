import SwiftUI

struct BeastDetailView: View {
    let beast: BeastCreature
    let onDelete: () -> Void

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                AppNavigationBar(title: beast.name, showBack: true)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        BeastComposedView(
                            head: beast.head,
                            beastBody: beast.body,
                            tail: beast.tail,
                            scale: 1.05,
                            topInset: 20
                        )
                        .frame(height: 250)
                        .padding(.top, 16)

                        VStack(alignment: .leading, spacing: 8) {
                            Text(beast.name)
                                .font(.sfPro(.largeTitle, weight: .semibold))
                                .foregroundStyle(AppColors.textPrimary)

                            HStack(alignment: .top, spacing: 12) {
                                Rectangle()
                                    .fill(AppColors.placeholder.opacity(0.36))
                                    .frame(width: 1, height: 92)

                                Text(beast.description)
                                    .font(.sfPro(.body, weight: .regular))
                                    .foregroundStyle(AppColors.textPrimary)
                                    .multilineTextAlignment(.leading)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .lineSpacing(1)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .background(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .fill(AppColors.cardBackground)
                        )
                        .padding(.horizontal, 24)

                        Button {
                            onDelete()
                        } label: {
                            Text("Delete creature")
                                .font(.sfPro(.body, weight: .regular))
                                .foregroundStyle(AppColors.textPrimary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 52)
                                .background(
                                    Capsule(style: .continuous)
                                        .fill(AppColors.error)
                                )
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal, 24)
                        .padding(.top, 8)

                        Spacer(minLength: 120)
                    }
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}
