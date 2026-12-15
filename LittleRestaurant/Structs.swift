import Playgrounds

#Playground("Class 2: Structs and Movie array") {
    // A struct groups related properties and behavior into one reusable type.
    struct Movie {
        let title: String
        let director: String
        let year: Int
        let genre: String

        func printDetails() {
            print("title: \(title), Director: \(director), Genre: \(genre)")
        }
    }

    // Create the three Movie values shown in the class example.
    let interstellar = Movie(
        title: "Interstellar",
        director: "Christopher Nolan",
        year: 2014,
        genre: "Sci-fi"
    )

    let darkKnight = Movie(
        title: "The Dark Knight",
        director: "Christopher Nolan",
        year: 2008,
        genre: "Action"
    )

    let toyStory = Movie(
        title: "Toy Story",
        director: "John Lasseter",
        year: 1995,
        genre: "Animated"
    )

    // First call printDetails() once for each value.
    interstellar.printDetails()
    darkKnight.printDetails()
    toyStory.printDetails()

    // Store the same values in an array, then call the method in a loop.
    let movies = [interstellar, darkKnight, toyStory]

    for movie in movies {
        movie.printDetails()
    }
}
