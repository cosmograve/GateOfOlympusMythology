import SwiftUI

struct BeastCreatorView: View {
    @State private var selectedHead: BeastHead?
    @State private var selectedBody: BeastBody?
    @State private var selectedTail: BeastTail?

    let onSave: (BeastCreature) -> Void

    private var generatedCreature: BeastCreature? {
        guard let head = selectedHead, let body = selectedBody, let tail = selectedTail else {
            return nil
        }
        return BeastGenerator.make(head: head, body: body, tail: tail)
    }

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                AppNavigationBar(title: "Add beast", showBack: true)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        preview
                            .padding(.top, 18)
                        infoCard

                        headSection
                        bodySection
                        tailSection

                        saveButton
                    }
                    .padding(.top, 8)
                    .padding(.bottom, 50)
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var preview: some View {
        Group {
            if let creature = generatedCreature {
                BeastComposedView(
                    head: creature.head,
                    beastBody: creature.body,
                    tail: creature.tail,
                    scale: 0.86,
                    topInset: 32
                )
                .frame(width: UIScreen.main.bounds.width * 0.5, height: UIScreen.main.bounds.width * 0.5)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
            } else {
                Circle()
                    .fill(AppColors.cardBackground)
                    .overlay(
                        ProgressView()
                            .tint(AppColors.textPrimary)
                    )
                    .frame(width: 170, height: 170)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 24)
            }
        }
    }

    private var infoCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(generatedCreature?.name ?? "NameBeast")
                .font(.sfPro(.title, weight: .semibold))
                .foregroundStyle(AppColors.textPrimary)

            HStack(alignment: .top, spacing: 12) {
                Rectangle()
                    .fill(AppColors.placeholder.opacity(0.36))
                    .frame(width: 1, height: 80)

                Text(generatedCreature?.description ?? "Description of the beast...")
                    .font(.sfPro(.body, weight: .regular))
                    .foregroundStyle(AppColors.placeholder.opacity(0.62))
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(AppColors.cardBackground)
        )
        .padding(.horizontal, 24)
    }

    private var headSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("SELECT HEAD")
                .font(.sfPro(.body, weight: .semibold))
                .foregroundStyle(AppColors.textPrimary)
                .padding(.horizontal, 24)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(BeastHead.allCases, id: \.self) { item in
                        beastOptionCell(
                            iconAsset: item.iconAsset,
                            title: item.title,
                            isSelected: selectedHead == item
                        ) {
                            selectedHead = item
                        }
                    }
                }
                .padding(.horizontal, 24)
            }
        }
    }

    private var bodySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("SELECT BODY")
                .font(.sfPro(.body, weight: .semibold))
                .foregroundStyle(AppColors.textPrimary)
                .padding(.horizontal, 24)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(BeastBody.allCases, id: \.self) { item in
                        beastOptionCell(
                            iconAsset: item.iconAsset,
                            title: item.title,
                            isSelected: selectedBody == item
                        ) {
                            selectedBody = item
                        }
                    }
                }
                .padding(.horizontal, 24)
            }
        }
    }

    private var tailSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("SELECT TAIL")
                .font(.sfPro(.body, weight: .semibold))
                .foregroundStyle(AppColors.textPrimary)
                .padding(.horizontal, 24)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(BeastTail.allCases, id: \.self) { item in
                        beastOptionCell(
                            iconAsset: item.iconAsset,
                            title: item.title,
                            isSelected: selectedTail == item
                        ) {
                            selectedTail = item
                        }
                    }
                }
                .padding(.horizontal, 24)
            }
        }
    }

    private var saveButton: some View {
        Button {
            guard let creature = generatedCreature else { return }
            onSave(creature)
        } label: {
            Text("Save my beast")
                .font(.sfPro(.body, weight: .regular))
                .foregroundStyle(AppColors.textPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(
                    Capsule(style: .continuous)
                        .fill(AppColors.buttonPrimary.opacity(generatedCreature == nil ? 0.65 : 1))
                )
        }
        .buttonStyle(.plain)
        .disabled(generatedCreature == nil)
        .padding(.horizontal, 24)
        .padding(.top, 6)
    }

    private func beastOptionCell(
        iconAsset: String,
        title: String,
        isSelected: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Image(iconAsset)
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(AppColors.textPrimary)
                    .frame(width: 34, height: 34)

                Text(title)
                    .font(.sfPro(.body, weight: .regular))
                    .foregroundStyle(AppColors.textPrimary)
            }
            .frame(width: 90, height: 90)
            .background(
                RoundedRectangle(cornerRadius: 17, style: .continuous)
                    .fill(isSelected ? AppColors.buttonPrimary : AppColors.cardBackground)
            )
        }
        .buttonStyle(.plain)
    }
}
