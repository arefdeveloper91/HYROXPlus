
import SwiftUI

struct ContentView: View {

    private let purple = Color(
        red: 0.58,
        green: 0.12,
        blue: 0.98
    )

    var body: some View {

        NavigationStack {

            ZStack {

                Color.black
                    .ignoresSafeArea()

                Circle()
                    .fill(purple.opacity(0.22))
                    .frame(width: 320, height: 320)
                    .blur(radius: 100)
                    .offset(x: 150, y: -300)

                Circle()
                    .fill(purple.opacity(0.16))
                    .frame(width: 250, height: 250)
                    .blur(radius: 90)
                    .offset(x: -150, y: 300)

                VStack(spacing: 0) {

                    Spacer()

                    Image(systemName: "figure.run")
                        .font(.system(size: 95, weight: .bold))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [
                                    purple,
                                    Color.purple,
                                    Color.white
                                ],
                                startPoint: .bottomLeading,
                                endPoint: .topTrailing
                            )
                        )
                        .shadow(color: purple.opacity(0.6), radius: 25)

                    HStack(spacing: 0) {
                        Text("HYROX")
                            .foregroundColor(.white)

                        Text("Plus")
                            .foregroundColor(purple)
                    }
                    .font(.system(size: 43, weight: .black))
                    .padding(.top, 25)

                    Text("TRAIN. TRACK. IMPROVE.")
                        .font(.system(size: 13, weight: .bold))
                        .tracking(3)
                        .foregroundColor(.gray)
                        .padding(.top, 12)

                    Text("Your HYROX training companion")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.top, 10)

                    Spacer()

                    NavigationLink {
                        LoginView()
                    } label: {
                        Text("GET STARTED")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 58)
                            .background(
                                LinearGradient(
                                    colors: [purple, Color.purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(Capsule())
                    }

                    NavigationLink {
                        LoginView()
                    } label: {
                        Text("SIGN IN")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 58)
                            .overlay {
                                Capsule()
                                    .stroke(purple, lineWidth: 1.5)
                            }
                    }
                    .padding(.top, 15)

                    HStack(spacing: 5) {
                        Text("No account?")
                            .foregroundColor(.gray)

                        NavigationLink("Sign Up") {
                            LoginView()
                        }
                        .foregroundColor(purple)
                        .fontWeight(.bold)
                    }
                    .font(.system(size: 13))
                    .padding(.top, 25)

                    Spacer()
                        .frame(height: 35)
                }
                .padding(.horizontal, 30)
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}

