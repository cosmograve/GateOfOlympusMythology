import SwiftUI

struct MythicalBeastScreenView: View {
    let beasts: [BeastCreature]
    let onAdd: () -> Void
    let onOpen: (BeastCreature) -> Void

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Color.clear.frame(width: 44, height: 44)

                    Spacer()

                    Text("Beast")
                        .font(.sfPro(.body, weight: .semibold))
                        .foregroundStyle(AppColors.textPrimary)

                    Spacer()

                    Button(action: onAdd) {
                        Image(systemName: "plus")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundStyle(AppColors.textPrimary)
                            .frame(width: 44, height: 44)
                            .background(
                                Circle()
                                    .fill(AppColors.cardBackground)
                            )
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 8)

                if beasts.isEmpty {
                    emptyState
                } else {
                    listState
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var emptyState: some View {
        VStack(spacing: 10) {
            Spacer()

            Image(systemName: "sparkles")
                .font(.system(size: 30, weight: .regular))
                .foregroundStyle(AppColors.textPrimary)

            Text("Nothing summoned")
                .font(.sfPro(.title2, weight: .semibold))
                .foregroundStyle(AppColors.textPrimary)

            Text("The ritual awaits you")
                .font(.sfPro(.title2, weight: .medium))
                .foregroundStyle(AppColors.placeholder.opacity(0.56))

            Spacer()
        }
        .padding(.bottom, 140)
    }

    private var listState: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 14) {
                ForEach(beasts) { beast in
                    Button {
                        onOpen(beast)
                    } label: {
                        HStack(spacing: 14) {
                            BeastComposedView(
                                head: beast.head,
                                beastBody: beast.body,
                                tail: beast.tail,
                                scale: 0.46,
                                topInset: 8
                            )
                            .frame(width: 122, height: 122)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(beast.name)
                                    .font(.sfPro(.title, weight: .semibold))
                                    .foregroundStyle(AppColors.textPrimary)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.7)
                                    .allowsTightening(true)
                                    .layoutPriority(1)

                                Text(beast.description)
                                    .font(.sfPro(.body, weight: .regular))
                                    .foregroundStyle(AppColors.placeholder.opacity(0.62))
                                    .lineLimit(3)
                                    .minimumScaleFactor(0.85)
                                    .allowsTightening(true)
                                    .multilineTextAlignment(.leading)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .fill(AppColors.cardBackground)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 18)
            .padding(.bottom, 140)
        }
    }
}

struct BeastComposedView: View {
    let head: BeastHead
    let beastBody: BeastBody
    let tail: BeastTail
    let scale: CGFloat
    var topInset: CGFloat = 18

    var body: some View {
        ZStack {
            Image(beastBody.previewAsset)
                .resizable()
                .scaledToFit()
                .frame(width: 320 * scale, height: 320 * scale)

            Image(tail.previewAsset)
                .resizable()
                .scaledToFit()
                .frame(width: 320 * scale, height: 320 * scale)

            Image(head.previewAsset)
                .resizable()
                .scaledToFit()
                .frame(width: 320 * scale, height: 320 * scale)
        }
        .padding(.top, topInset)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
