import SwiftUI

struct SpeakerComparisonView: View {
    @State private var isMuted = false

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                Text("SwiftUI + Core Animation")
                    .font(.title.bold())

                Text("Same fade. Different control.")
                    .font(.headline)

                HStack(alignment: .top, spacing: 24) {
                    VStack(spacing: 16) {
                        Text("SwiftUI")
                            .font(.headline)
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 64, weight: .regular))
                            .imageScale(.medium)
                            .frame(width: 90, height: 90)
                            .opacity(isMuted ? 0.25 : 1)
                            .accessibilityHidden(true)
                        Text("0.4 seconds")
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity)

                    VStack(spacing: 16) {
                        Text("Core Animation")
                            .font(.headline)
                        SpeakerLayerView(isMuted: isMuted)
                        .frame(width: 90, height: 90)
                        .accessibilityHidden(true)
                        Text("0.4 seconds")
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity)
                }
                .foregroundStyle(.blue)

                Button {
                    withAnimation(.linear(duration: 0.4)) {
                        isMuted.toggle()
                    }
                } label: {
                    Text(isMuted ? "Unmute" : "Mute")
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)

            }
            .multilineTextAlignment(.center)
            .padding(24)
        }
    }
}

#Preview {
    SpeakerComparisonView()
}
