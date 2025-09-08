//
//  Task.swift
//  lab-task-squirrel
//
//  Created by Charlie Hieger on 11/15/22.
//

import UIKit
import CoreLocation

class Task {
    let title: String
    let description: String
    var image: UIImage?
    var imageLocation: CLLocation?
    var isComplete: Bool {
        image != nil
    }

    init(title: String, description: String) {
        self.title = title
        self.description = description
    }

    func set(_ image: UIImage, with location: CLLocation) {
        self.image = image
        self.imageLocation = location
    }
}

extension Task {
    static var mockedTasks: [Task] {
        return [
            Task(title: "Go for a mile run at a nice park ",
                 description: "Try to go for a mile run at a nice park. Make sure to bring water to stay hydrated!"),
            Task(title: "Take the dog(s) to a dog friendly park",
                 description: "Take the dog(s) to a dog friendly park so they can run around and play. Don't forget the doggy treats and water!"),
            Task(title: "Go to Barnes and Noble to purchase a book",
                 description: "If you are going to Barnes and Noble, don't be shy and grab a book to read in your spare time!")
        ]
    }
}
