import SwiftUI

struct OracleHomeView: View {
    @State private var question = ""
    @State private var showValidationError = false
    @FocusState private var isQuestionFocused: Bool

    let onReceiveProphecy: (String) -> Void

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                AppNavigationBar(title: "The oracle")

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 14) {
                        Image("oracle_cards")
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 330)
                            .padding(.top, 16)

                        Image("oracle_scroll_closed")
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 340)

                        questionInput
                            .padding(.top, 6)

                        if showValidationError {
                            Text("You need to fill in this field")
                                .font(.sfPro(.body, weight: .semibold))
                                .foregroundStyle(AppColors.error)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 24)
                        }

                        Button {
                            let trimmed = question.trimmingCharacters(in: .whitespacesAndNewlines)
                            guard !trimmed.isEmpty else {
                                showValidationError = true
                                return
                            }

                            isQuestionFocused = false
                            showValidationError = false
                            onReceiveProphecy(trimmed)
                        } label: {
                            Text("Receive Prophecy")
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
                        .padding(.top, 18)
                        .padding(.horizontal, 24)
                    }
                    .padding(.bottom, 150)
                }
                .scrollDismissesKeyboard(.interactively)
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button {
                    isQuestionFocused = false
                } label: {
                    Image(systemName: "keyboard.chevron.compact.down")
                        .foregroundStyle(AppColors.textPrimary)
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var questionInput: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(AppColors.cardBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(showValidationError ? AppColors.error : .clear, lineWidth: 1.5)
                )

            if question.isEmpty {
                Text("Ask your question about the future...")
                    .font(.sfPro(.body, weight: .regular))
                    .foregroundStyle(AppColors.placeholder.opacity(0.35))
                    .padding(.horizontal, 18)
                    .padding(.vertical, 16)
            }

            TextField("", text: $question, axis: .vertical)
                .font(.sfPro(.body, weight: .regular))
                .foregroundStyle(AppColors.textPrimary)
                .textInputAutocapitalization(.sentences)
                .focused($isQuestionFocused)
                .lineLimit(2...4)
                .padding(.horizontal, 18)
                .padding(.vertical, 16)
                .onChange(of: question) { newValue in
                    if !newValue.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        showValidationError = false
                    }
                }
        }
        .frame(height: 117)
        .padding(.horizontal, 24)
    }
}
