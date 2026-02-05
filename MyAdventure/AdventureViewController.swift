//
//  AdventureViewController.swift
//  MyAdventure
//
//  Created by user289249 on 2/5/26.
//

import UIKit

final class AdventureViewController: UIViewController {

    private let storyLabel = UILabel()
    private let choiceButton1 = UIButton(type: .system)
    private let choiceButton2 = UIButton(type: .system)
    private let choiceButton3 = UIButton(type: .system)
    private let restartButton = UIButton(type: .system)

    private let controller = AdventureController(nodes: AdventureData.nodes, startID: AdventureData.startID)

    private let backgroundLayer = CAGradientLayer()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackground()
        setupUI()
        updateUI()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        backgroundLayer.frame = view.bounds
    }

    private func setupBackground() {
        backgroundLayer.colors = [
            UIColor.systemTeal.withAlphaComponent(0.35).cgColor,
            UIColor.systemBlue.withAlphaComponent(0.35).cgColor,
            UIColor.systemIndigo.withAlphaComponent(0.35).cgColor
        ]
        backgroundLayer.startPoint = CGPoint(x: 0.2, y: 0.0)
        backgroundLayer.endPoint = CGPoint(x: 0.8, y: 1.0)
        view.layer.insertSublayer(backgroundLayer, at: 0)
        view.backgroundColor = .systemBackground
    }

    private func styleButton(_ button: UIButton) {
        button.titleLabel?.font = .preferredFont(forTextStyle: .headline)
        button.contentEdgeInsets = UIEdgeInsets(top: 14, left: 16, bottom: 14, right: 16)
        button.backgroundColor = UIColor.secondarySystemBackground.withAlphaComponent(0.85)
        button.layer.cornerRadius = 14
        button.layer.masksToBounds = true
    }

    private func setupUI() {
        storyLabel.numberOfLines = 0
        storyLabel.textAlignment = .center
        storyLabel.font = .preferredFont(forTextStyle: .title2)

        styleButton(choiceButton1)
        styleButton(choiceButton2)
        styleButton(choiceButton3)
        styleButton(restartButton)

        choiceButton1.tag = 0
        choiceButton2.tag = 1
        choiceButton3.tag = 2

        choiceButton1.addTarget(self, action: #selector(choiceTapped(_:)), for: .touchUpInside)
        choiceButton2.addTarget(self, action: #selector(choiceTapped(_:)), for: .touchUpInside)
        choiceButton3.addTarget(self, action: #selector(choiceTapped(_:)), for: .touchUpInside)
        restartButton.addTarget(self, action: #selector(restartTapped), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            storyLabel,
            choiceButton1,
            choiceButton2,
            choiceButton3,
            restartButton
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.alignment = .fill
        stack.distribution = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        ])
    }

    private func updateUI() {
        let node = controller.currentNode
        storyLabel.text = node.story

        let buttons = [choiceButton1, choiceButton2, choiceButton3]

        for (i, button) in buttons.enumerated() {
            if i < node.choices.count {
                button.isHidden = false
                button.setTitle(node.choices[i].text, for: .normal)
            } else {
                button.isHidden = true
            }
        }

        if node.isEnding {
            buttons.forEach { $0.isHidden = true }
            restartButton.isHidden = false
            restartButton.setTitle("Restart Mermaid Quest", for: .normal)
        } else {
            restartButton.isHidden = true
        }
    }

    @objc private func choiceTapped(_ sender: UIButton) {
        controller.choose(sender.tag)
        updateUI()
    }

    @objc private func restartTapped() {
        controller.restart(startID: AdventureData.startID)
        updateUI()
    }
}
