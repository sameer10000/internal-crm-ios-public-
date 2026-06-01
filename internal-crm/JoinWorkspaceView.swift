//
//  JoinWorkspaceView.swift
//  internal-crm
//
//  Created by Sameer on 01/06/26.
//


import SwiftUI

struct JoinWorkspaceView: View {
    let workspaceName: String
    let onJoin: () -> Void
    let onCancel: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 24) {
                ZStack(alignment: .bottomTrailing) {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(
                            LinearGradient(
                                colors: [.black, .blue.opacity(0.7)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 120, height: 120)
                        .overlay(
                            Image(systemName: "shippingbox.fill")
                                .font(.system(size: 48))
                                .foregroundColor(.white.opacity(0.8))
                        )

                    Circle()
                        .fill(Color(.systemBackground))
                        .frame(width: 46, height: 46)
                        .overlay(
                            Image(systemName: "checkmark.seal.fill")
                                .font(.title2)
                                .foregroundColor(.blue)
                        )
                        .offset(x: 14, y: 14)
                }

                VStack(spacing: 10) {
                    Text(workspaceName)
                        .font(.largeTitle)
                        .bold()
                        .multilineTextAlignment(.center)

                    HStack(spacing: 8) {
                        Image(systemName: "person.2")
                        Text("1,240 members active this week")
                    }
                    .font(.headline)
                    .foregroundColor(.gray)
                }

                WorkspaceBenefitCard(
                    icon: "lock.open.fill",
                    title: "Shared Resources",
                    subtitle: "Instant access to team channels, asset libraries, and projects."
                )

                WorkspaceBenefitCard(
                    icon: "bolt.fill",
                    title: "Seamless Collaboration",
                    subtitle: "Real-time editing and asynchronous workflows with your squad."
                )

                Button(action: onJoin) {
                    HStack {
                        Text("Join Workspace")
                            .font(.headline)

                        Image(systemName: "chevron.right")
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
                }

                Button("Not the right workspace?") {
                    onCancel()
                }
                .font(.headline)
                .foregroundColor(.blue)
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(20)
            .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 2)

            Text("By joining, you agree to \(workspaceName)'s Workspace Terms and code of conduct.")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()
        }
        .padding()
    }
}

struct WorkspaceBenefitCard: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 58, height: 58)
                .background(Color.blue.opacity(0.12))
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)

                Text(subtitle)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(14)
    }
}