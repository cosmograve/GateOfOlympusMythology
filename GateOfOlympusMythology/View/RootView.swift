import SwiftUI
import UIKit

enum AppTab: CaseIterable, Hashable {
    case forge
    case oracle
    case pantheon

    static let orderedTabs: [AppTab] = [.forge, .oracle, .pantheon]

    var title: String {
        switch self {
        case .forge: return "Forge"
        case .oracle: return "Oracle"
        case .pantheon: return "Pantheon"
        }
    }

    var iconName: String {
        switch self {
        case .forge: return "tab_forge"
        case .oracle: return "tab_oracle"
        case .pantheon: return "tab_pantheon"
        }
    }
}

enum AppRoute: Hashable {
    case oracleResult(question: String, prophecy: String)
    case pantheonResult(patron: GodProfile)
    case forgeCreator
    case forgeDetail(beast: BeastCreature)
}

struct RootView: View {
    @State private var selectedTab: AppTab = .oracle
    @State private var navigationPath: [AppRoute] = []
    @State private var keyboardHeight: CGFloat = 0
    @State private var beasts: [BeastCreature] = BeastRepository.load()
    @Namespace private var tabSelectionAnimation

    private let selectedColor = AppColors.tabSelected
    private let unselectedColor = AppColors.tabUnselected
    private let containerColor = AppColors.tabBarBackground
    private let selectedBackgroundColor = AppColors.tabSelectedCapsule

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack(alignment: .bottom) {
                currentScreen
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .ignoresSafeArea(edges: .bottom)

                if navigationPath.isEmpty {
                    tabBar
                        .offset(y: keyboardHeight)
                }
            }
            .background(AppColors.background.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case let .oracleResult(question, prophecy):
                    OracleResultView(question: question, initialProphecy: prophecy)
                case let .pantheonResult(patron):
                    PantheonResultView(patron: patron)
                case .forgeCreator:
                    BeastCreatorView { creature in
                        beasts.insert(creature, at: 0)
                        BeastRepository.save(beasts)
                        navigationPath.removeLast()
                    }
                case let .forgeDetail(beast):
                    BeastDetailView(beast: beast) {
                        beasts.removeAll { $0.id == beast.id }
                        BeastRepository.save(beasts)
                        navigationPath.removeLast()
                    }
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillChangeFrameNotification)) { notification in
                guard
                    let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect
                else {
                    return
                }

                let screenHeight = UIScreen.main.bounds.height
                let overlap = max(0, screenHeight - frame.minY)
                keyboardHeight = overlap
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in
                keyboardHeight = 0
            }
        }
    }

    @ViewBuilder
    private var currentScreen: some View {
        switch selectedTab {
        case .forge:
            MythicalBeastScreenView(
                beasts: beasts,
                onAdd: { navigationPath.append(.forgeCreator) },
                onOpen: { beast in navigationPath.append(.forgeDetail(beast: beast)) }
            )
        case .oracle:
            OracleHomeView { question in
                let prophecy = OracleProphecyEngine.generateRandom(for: question)
                navigationPath.append(.oracleResult(question: question, prophecy: prophecy))
            }
        case .pantheon:
            DivinePatronScreenView { patron in
                navigationPath.append(.pantheonResult(patron: patron))
            }
        }
    }

    private var tabBar: some View {
        HStack(spacing: 6) {
            ForEach(AppTab.orderedTabs, id: \.self) { tab in
                Button {
                    withAnimation(.spring(response: 0.34, dampingFraction: 0.82)) {
                        selectedTab = tab
                    }
                } label: {
                    TabBarItemView(
                        tab: tab,
                        isSelected: selectedTab == tab,
                        selectedColor: selectedColor,
                        unselectedColor: unselectedColor,
                        selectedBackgroundColor: selectedBackgroundColor,
                        selectionAnimation: tabSelectionAnimation
                    )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(8)
        .background(
            Capsule(style: .continuous)
                .fill(containerColor)
                .overlay(
                    Capsule(style: .continuous)
                        .stroke(AppColors.textPrimary.opacity(0.12), lineWidth: 1)
                )
                .shadow(color: AppColors.background.opacity(0.55), radius: 18, x: 0, y: 8)
                .shadow(color: AppColors.textPrimary.opacity(0.06), radius: 4, x: 0, y: 0)
        )
        .padding(.horizontal, 36)
        .padding(.bottom, 14)
    }
}

private struct TabBarItemView: View {
    let tab: AppTab
    let isSelected: Bool
    let selectedColor: Color
    let unselectedColor: Color
    let selectedBackgroundColor: Color
    let selectionAnimation: Namespace.ID

    private var itemColor: Color {
        isSelected ? selectedColor : unselectedColor
    }

    private var itemBackground: Color {
        isSelected ? selectedBackgroundColor : .clear
    }

    var body: some View {
        VStack(spacing: 6) {
            Image(tab.iconName)
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 17, height: 17)
                .foregroundStyle(itemColor)

            Text(tab.title)
                .font(.sfPro(.callout, weight: .semibold))
                .foregroundStyle(itemColor)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 62)
        .background(
            ZStack {
                if isSelected {
                    Capsule(style: .continuous)
                        .fill(itemBackground)
                        .matchedGeometryEffect(id: "tab_selection_capsule", in: selectionAnimation)
                }
            }
        )
    }
}

#Preview {
    RootView()
}
