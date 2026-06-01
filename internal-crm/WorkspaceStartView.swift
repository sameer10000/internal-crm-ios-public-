//
//  WorkspaceStartView.swift
//  internal-crm
//
//  Created by Sameer on 01/06/26.
//


import SwiftUI

struct WorkspaceStartView: View {
    let onCreate: () -> Void
    let onJoin: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Get started with your workspace")
                .font(.largeTitle)
                .bold()
                .padding(.top, 40)

            Text("Choose how you want to begin collaborating with your team.")
                .font(.title3)
                .foregroundColor(.gray)

            Button(action: onCreate) {
                WorkspaceCard(
                    icon: "plus",
                    title: "Create a Workspace",
                    subtitle: "Start a fresh team environment for your project."
                )
            }

            Button(action: onJoin) {
                WorkspaceCard(
                    icon: "person.2",
                    title: "Join a Workspace",
                    subtitle: "Find and connect with an existing team."
                )
            }

            RoundedRectangle(cornerRadius: 22)
                .fill(Color.gray.opacity(0.2))
                .frame(height: 220)
                .overlay(
                    Text("Workspace Preview")
                        .foregroundColor(.gray)
                )

            Spacer()
        }
        .padding()
    }
}

struct WorkspaceCard: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 20) {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(.blue)
                .frame(width: 72, height: 72)
                .background(Color.blue.opacity(0.12))
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.title2)
                    .bold()
                    .foregroundColor(.primary)

                Text(subtitle)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.leading)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.3))
        )
        .cornerRadius(16)
    }
}

