import SwiftUI

struct LoadingView: View {
    @State private var animatedProgress: CGFloat = 0
    private let orbAssetName = "loading_orb"

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 70) {
                Spacer()

                Image(orbAssetName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 230)

                GradientProgressBar(progress: animatedProgress)
                    .frame(height: 22)
                    .padding(.horizontal, 34)

                Spacer()
            }
        }
        .task {
            animatedProgress = 0
            try? await Task.sleep(nanoseconds: 150_000_000)
            withAnimation(.easeOut(duration: 2.0)) {
                animatedProgress = 1
            }
        }
    }
}

private struct GradientProgressBar: View {
    let progress: CGFloat

    var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            let inset: CGFloat = 2
            let innerWidth = max(width - (inset * 2), 0)
            let fillWidth = innerWidth * min(max(progress, 0), 1)

            ZStack(alignment: .leading) {
                Capsule(style: .continuous)
                    .fill(AppColors.progressTrack)

                Capsule(style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                AppColors.progressGradientStart,
                                AppColors.progressGradientEnd
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: fillWidth)
                    .padding(inset)
            }
            .overlay(
                Capsule(style: .continuous)
                    .stroke(AppColors.buttonPrimary, lineWidth: 2)
            )
        }
    }
}

#Preview {
    LoadingView()
        .dynamicTypeSize(.medium)
        .preferredColorScheme(.dark)
    
}
