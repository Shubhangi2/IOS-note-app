//
//  Note.swift
//  second
//
//  Created by Shubhangi on 10/07/26.
//

import Foundation

struct Note : Codable , Identifiable, Hashable{
    var id = UUID()
    var title: String
    var content: String
}
