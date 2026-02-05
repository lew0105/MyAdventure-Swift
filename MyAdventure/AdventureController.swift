//
//  AdventureController.swift
//  MyAdventure
//
//  Created by user289249 on 2/5/26.
//

import Foundation

final class AdventureController {
    private let nodes: [String: AdventureNode]
    private(set) var currentNode: AdventureNode

    init(nodes: [String: AdventureNode], startID: String) {
        self.nodes = nodes
        self.currentNode = nodes[startID]!
    }

    func choose(_ index: Int) {
        guard index >= 0, index < currentNode.choices.count else { return }
        let nextID = currentNode.choices[index].destinationID
        guard let next = nodes[nextID] else { return }
        currentNode = next
    }

    func restart(startID: String) {
        guard let start = nodes[startID] else { return }
        currentNode = start
    }
}

