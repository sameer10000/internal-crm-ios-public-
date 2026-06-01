//
//  EmailMessage.swift
//  internal-crm
//
//  Created by Sameer on 31/05/26.
//
import Foundation

struct EmailMessage: Codable, Identifiable {
    let id: String
    let from: String
    let subject: String
    let date: String
    let snippet: String
}
