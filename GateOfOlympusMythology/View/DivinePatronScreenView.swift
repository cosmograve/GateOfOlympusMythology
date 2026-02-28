import SwiftUI

struct DivinePatronScreenView: View {
    @State private var birthDate = Date()
    @State private var selectedTrait: DominantTrait?
    @State private var isTraitExpanded = false
    let onConsult: (GodProfile) -> Void

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                AppNavigationBar(title: "Divine Patron")

                ScrollView(showsIndicators: false) {
                    formView
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var formView: some View {
        VStack(spacing: 14) {
            Image("pantheon_hand")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 260)
                .padding(.top, 16)

            titleLabel("Birth date")
                .padding(.horizontal, 24)
                .padding(.top, 6)

            dateField
                .padding(.horizontal, 24)

            titleLabel("Dominant trait")
                .padding(.horizontal, 24)
                .padding(.top, 6)

            traitDropdown
                .padding(.horizontal, 24)

            if isTraitExpanded {
                traitMenu
                    .padding(.horizontal, 24)
            }

            Button {
                guard let trait = selectedTrait else { return }
                isTraitExpanded = false
                onConsult(DivinePatronEngine.patron(for: birthDate, trait: trait))
            } label: {
                Text("Consult the fates")
                    .font(.sfPro(.body, weight: .regular))
                    .foregroundStyle(AppColors.textPrimary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(
                        Capsule(style: .continuous)
                            .fill(AppColors.buttonPrimary.opacity(selectedTrait == nil ? 0.65 : 1))
                    )
            }
            .buttonStyle(.plain)
            .disabled(selectedTrait == nil)
            .padding(.horizontal, 24)
            .padding(.top, 24)

            Spacer(minLength: 120)
        }
    }

    private var dateField: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(AppColors.cardBackground)

            HStack {
                DatePicker(
                    "",
                    selection: $birthDate,
                    displayedComponents: .date
                )
                .datePickerStyle(.compact)
                .labelsHidden()
                .environment(\.locale, Locale(identifier: "en_US"))
                .tint(AppColors.placeholder.opacity(0.62))
                .font(.sfPro(.body, weight: .regular))

                Spacer()

                Image(systemName: "calendar")
                    .font(.system(size: 21, weight: .semibold))
                    .foregroundStyle(AppColors.placeholder.opacity(0.62))
            }
            .padding(.horizontal, 16)
        }
        .frame(height: 52)
    }

    private var traitDropdown: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                isTraitExpanded.toggle()
            }
        } label: {
            HStack {
                Text(selectedTrait?.rawValue ?? "Select your essence...")
                    .font(.sfPro(.body, weight: .regular))
                    .foregroundStyle(
                        selectedTrait == nil
                            ? AppColors.placeholder.opacity(0.95)
                            : AppColors.textPrimary
                    )

                Spacer()

                Image(systemName: isTraitExpanded ? "chevron.up" : "chevron.down")
                    .font(.system(size: 20, weight: .regular))
                    .foregroundStyle(AppColors.textPrimary)
            }
            .padding(.horizontal, 16)
            .frame(height: 52)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(AppColors.cardBackground)
            )
        }
        .buttonStyle(.plain)
    }

    private var traitMenu: some View {
        VStack(spacing: 0) {
            ForEach(Array(DominantTrait.allCases.enumerated()), id: \.element) { index, trait in
                Button {
                    selectedTrait = trait
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isTraitExpanded = false
                    }
                } label: {
                    HStack {
                        Text(trait.rawValue)
                            .font(.sfPro(.body, weight: .regular))
                            .foregroundStyle(AppColors.textPrimary)

                        Spacer()

                        Image(systemName: trait.iconName)
                            .font(.system(size: 20, weight: .regular))
                            .foregroundStyle(AppColors.textPrimary)
                    }
                    .padding(.horizontal, 16)
                    .frame(height: 60)
                }
                .buttonStyle(.plain)

                if index < DominantTrait.allCases.count - 1 {
                    Divider()
                        .overlay(AppColors.placeholder.opacity(0.16))
                        .padding(.horizontal, 16)
                }
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(AppColors.cardBackground)
        )
    }

    private func titleLabel(_ text: String) -> some View {
        Text(text)
            .font(.sfPro(.body, weight: .semibold))
            .foregroundStyle(AppColors.textPrimary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
