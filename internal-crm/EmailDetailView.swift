//
//  EmailDetailView.swift
//  internal-crm
//
//  Created by Sameer on 31/05/26.
//
import SwiftUI

struct EmailDetailView: View {

    let email: EmailMessage

    var body: some View {

        ScrollView {

            VStack(
                alignment: .leading,
                spacing: 16
            ) {

                Text(email.subject)
                    .font(.title)
                    .bold()

                Text(email.from)
                    .foregroundColor(.gray)

                Text(email.date)
                    .foregroundColor(.gray)

                Divider()

                Text(email.snippet)

                Spacer()
            }
            .padding()
        }
    }
}
