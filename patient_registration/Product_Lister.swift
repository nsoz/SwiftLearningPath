struct ThreatmentMethod {
    let illness: String
    let treatmentMethod: String
    let result: String
}

struct Person {
    let name: String
    let age: Int
    let illness: String
    let treatmentHistory: ThreatmentMethod
}

func main() {
    print("Enter the name:")
    guard let name = readLine() else { return }

    print("Enter the age:")
    guard let ageStr = readLine(),
          let age = Int(ageStr) else { return }

    print("Enter the illness name:")
    guard let illness = readLine() else { return }

    print("Are there any treatment history? (yes/no)")
    guard let answer = readLine() else { return }

    let treatmentHistory: ThreatmentMethod

    if answer.lowercased() == "yes" {
        print("Please enter the past illness name:")
        guard let pastIllness = readLine() else { return }

        print("Please enter the past treatment method:")
        guard let method = readLine() else { return }

        print("Please enter the past result:")
        guard let result = readLine() else { return }

        treatmentHistory = ThreatmentMethod(
            illness: pastIllness,
            treatmentMethod: method,
            result: result
        )
    } else {
        treatmentHistory = ThreatmentMethod(
            illness: "no data",
            treatmentMethod: "no data",
            result: "no data"
        )
    }

    let person = Person(
        name: name,
        age: age,
        illness: illness,
        treatmentHistory: treatmentHistory
    )

    print("\n--- PERSON INFO ---")
    print(person)
}

main()
