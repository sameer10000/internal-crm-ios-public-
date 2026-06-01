//
//  CalendarEvent.swift
//  internal-crm
//
//  Created by Sameer on 31/05/26.
//


import Foundation

struct CalendarEvent: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let location: String
    let start: String
    let end: String
}