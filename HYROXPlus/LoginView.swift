//
//  LoginView.swift
//  HYROXPlus
//
//  Created by Aref mehmari chucri on 30/11/26.
//


import SwiftUI

struct LoginView: View {

    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var isCreatingAccount = false

    private let purple = Color(
        red: 0.58,
        green: 0.12,
        blue: 0.98
    )

    var body: some View {

        ZStack {

            Color.black
                .ignoresSafeArea()

            Circle()
                .fill(purple.opacity(0.20))
                .frame(width: 300, height: 300)
                .blur(radius: 100)
                .offset(x: 160, y: -320)

            VStack(alignment: .leading, spacing: 25) {

                Spacer()

                // Logo
                HStack(spacing: 8) {
                    Image(systemName: "figure.run")
                        .foregroundColor(purple)
                        .font(.system(size: 35, weight: .bold))

                    Text("HYROX")
                        .foregroundColor(.white)

                    Text("Plus")
                        .foregroundColor(purple)
                }
                .font(.system(size: 30, weight: .black))

                // Title
                VStack(alignment: .leading, spacing: 8) {

                    Text(isCreatingAccount ? "Create Account" : "Welcome Back")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)

                    Text(
                        isCreatingAccount
                        ? "Create your account and start training."
                        : "Sign in to continue your HYROX journey."
                    )
                    .font(.system(size: 15))
                    .foregroundColor(.gray)
                }
                .padding(.top, 25)

                // Email
                VStack(alignment: .leading, spacing: 10) {

                    Text("EMAIL ADDRESS")
                        .font(.system(size: 12, weight: .bold))
                        .tracking(1.5)
                        .foregroundColor(.gray)

                    HStack {
                        Image(systemName: "envelope")
                            .foregroundColor(purple)

                        TextField("Enter your email", text: $email)
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .overlay {
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.white.opacity(0.12), lineWidth: 1)
                    }
                }

                // Password
                VStack(alignment: .leading, spacing: 10) {

                    Text("PASSWORD")
                        .font(.system(size: 12, weight: .bold))
                        .tracking(1.5)
                        .foregroundColor(.gray)

                    HStack {

                        Image(systemName: "lock")
                            .foregroundColor(purple)

                        Group {
                            if showPassword {
                                TextField("Enter your password", text: $password)
                            } else {
                                SecureField("Enter your password", text: $password)
                            }
                        }
                        .foregroundColor(.white)

                        Button {
                            showPassword.toggle()
                        } label: {
                            Image(systemName: showPassword ? "eye.slash" : "eye")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .overlay {
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.white.opacity(0.12), lineWidth: 1)
                    }
                }

                // Forgot password
                if !isCreatingAccount {
                    HStack {
                        Spacer()

                        Button("Forgot Password?") {
                            // Recuperação será implementada depois.
                        }
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(purple)
                    }
                }

                // Main button
                Button {
                    // Autenticação será implementada na próxima etapa.
                } label: {
                    Text(isCreatingAccount ? "CREATE ACCOUNT" : "SIGN IN")
                        .font(.system(size: 15, weight: .bold))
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
                        .shadow(color: purple.opacity(0.35), radius: 12)
                }

                // Account switch
                HStack {
                    Spacer()

                    Text(
                        isCreatingAccount
                        ? "Already have an account?"
                        : "Don't have an account?"
                    )
                    .foregroundColor(.gray)

                    Button(isCreatingAccount ? "Sign In" : "Sign Up") {
                        withAnimation {
                            isCreatingAccount.toggle()
                        }
                    }
                    .foregroundColor(purple)
                    .fontWeight(.bold)

                    Spacer()
                }
                .font(.system(size: 13))

                Spacer()
            }
            .padding(.horizontal, 28)
        }
        .preferredColorScheme(.dark)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

#Preview {
    NavigationStack {
        LoginView()
    }
}
