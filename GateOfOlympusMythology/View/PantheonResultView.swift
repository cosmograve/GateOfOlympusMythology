import SwiftUI

struct PantheonResultView: View {
    let patron: GodProfile

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                AppNavigationBar(title: "Divine Patron", showBack: true)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 14) {
                        Image(patron.assetName)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 300)
                            .padding(.top, 18)

                        VStack(spacing: 10) {
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(AppColors.cardAlternativeInner)
                                .frame(height: 68)
                                .overlay(
                                    Text("Your Patron - \(patron.name) \(patron.titleSymbol)")
                                        .font(.sfPro(.title2, weight: .semibold))
                                        .foregroundStyle(AppColors.textPrimary)
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 16)
                                )

                            Text(patron.description)
                                .font(.sfPro(.body, weight: .regular))
                                .foregroundStyle(AppColors.textPrimary)
                                .multilineTextAlignment(.leading)
                                .lineSpacing(2)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding(14)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(AppColors.cardAlternative)
                        )
                        .padding(.horizontal, 24)

                        Spacer(minLength: 140)
                    }
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

