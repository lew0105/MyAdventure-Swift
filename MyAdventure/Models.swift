//
//  Models.swift
//  MyAdventure
//
//  Created by user289249 on 2/5/26.
//

import Foundation

struct Choice {
    let text: String
    let destinationID: String
}

struct AdventureNode {
    let id: String
    let story: String
    let choices: [Choice]
    let isEnding: Bool
    let endingSuccess: Bool?
}

