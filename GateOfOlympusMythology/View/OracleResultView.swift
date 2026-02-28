import SwiftUI

struct OracleResultView: View {
    let question: String
    @State private var prophecy: String

    init(question: String, initialProphecy: String) {
        self.question = question
        _prophecy = State(initialValue: initialProphecy)
    }

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                AppNavigationBar(title: "The oracle", showBack: true)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        Image("oracle_cards")
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 330)
                            .padding(.top, 16)

                        ZStack {
                            Image("oracle_scroll_open")
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: 360)
                                .overlay {
                                    GeometryReader { geometry in
                                        Text(prophecy)
                                            .font(.sfPro(.body, weight: .semibold))
                                            .foregroundStyle(AppColors.textPrimary)
                                            .multilineTextAlignment(.center)
                                            .lineSpacing(2)
                                            .lineLimit(6)
                                            .minimumScaleFactor(0.72)
                                            .frame(
                                                width: geometry.size.width * 0.58,
                                                height: geometry.size.height * 0.36
                                            )
                                            .position(
                                                x: geometry.size.width * 0.5,
                                                y: geometry.size.height * 0.55
                                            )
                                    }
                                }

                            Color.clear
                        }

                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                prophecy = OracleProphecyEngine.generateRandom(for: question)
                            }
                        } label: {
                            Text("Try again")
                                .font(.sfPro(.body, weight: .regular))
                                .foregroundStyle(AppColors.textPrimary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 52)
                                .background(
                                    Capsule(style: .continuous)
                                        .fill(AppColors.buttonPrimary)
                                )
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal, 24)
                        .padding(.top, 10)
                    }
                    .padding(.bottom, 80)
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}
