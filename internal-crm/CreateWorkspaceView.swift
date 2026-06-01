//
//  CreateWorkspaceView.swift
//  internal-crm
//
//  Created by Sameer on 01/06/26.
//


import SwiftUI
import PhotosUI

struct CreateWorkspaceView: View {
    let onContinue: (String) -> Void

    @State private var companyName = ""
    @State private var selectedImage: PhotosPickerItem?
    @State private var workspaceImage: Image?

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("What's your company's name?")
                .font(.largeTitle)
                .bold()
                .padding(.top, 40)

            Text("This will be the name of your shared workspace where your team collaborates.")
                .font(.title3)
                .foregroundColor(.gray)

            VStack(alignment: .leading, spacing: 8) {
                Text("Company Name")
                    .font(.headline)
                    .foregroundColor(.gray)

                TextField("Acme Corp", text: $companyName)
                    .font(.title3)
                    .padding()
                    .frame(height: 64)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.4))
                    )
            }

            HStack(spacing: 16) {
                PhotosPicker(selection: $selectedImage, matching: .images) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.gray.opacity(0.15))
                            .frame(height: 160)

                        if let workspaceImage {
                            workspaceImage
                                .resizable()
                                .scaledToFill()
                                .frame(height: 160)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        } else {
                            VStack {
                                Image(systemName: "photo")
                                    .font(.largeTitle)

                                Text("Upload Image")
                                    .font(.headline)
                            }
                            .foregroundColor(.gray)
                        }
                    }
                }

                VStack(spacing: 12) {
                    Image(systemName: "building.2.fill")
                        .font(.largeTitle)

                    Text("Identity Hub")
                        .font(.headline)
                }
                .foregroundColor(.blue)
                .frame(maxWidth: .infinity)
                .frame(height: 160)
                .background(Color.blue.opacity(0.12))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.blue.opacity(0.25))
                )
                .cornerRadius(16)
            }

            Button {
                onContinue(companyName)
            } label: {
                Text("Continue")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(companyName.isEmpty ? Color.gray.opacity(0.2) : Color.blue)
                    .foregroundColor(companyName.isEmpty ? .gray : .white)
                    .cornerRadius(14)
            }
            .disabled(companyName.isEmpty)

            Text("By continuing, you agree to our Terms of Service and Privacy Policy.")
                .font(.subheadline)
                .bold()
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)

            Spacer()
        }
        .padding()
        .onChange(of: selectedImage) { oldValue, newValue in
            Task {
                if let data = try? await newValue?.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data) {
                    workspaceImage = Image(uiImage: uiImage)
                }
            }
        }
    }
}
