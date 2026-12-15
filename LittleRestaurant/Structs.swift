import Playgrounds

#Playground("Class 2: Structs mini-challenge") {
    // A struct groups related values into one reusable type.
    struct Movie {
        let title: String
        let director: String
        let year: Int
        let genre: String

        func printDetails() {
            print("Title: \(title), Director: \(director), Year: \(year), Genre: \(genre)")
        }
    }

    // Three value instances satisfy the challenge and show different data.
    let spiritedAway = Movie(
        title: "Spirited Away",
        director: "Hayao Miyazaki",
        year: 2001,
        genre: "Animation"
    )

    let hiddenFigures = Movie(
        title: "Hidden Figures",
        director: "Theodore Melfi",
        year: 2016,
        genre: "Drama"
    )

    let coco = Movie(
        title: "Coco",
        director: "Lee Unkrich",
        year: 2017,
        genre: "Animation"
    )

    // Call the method once for each Movie instance.
    spiritedAway.printDetails()
    hiddenFigures.printDetails()
    coco.printDetails()
}
