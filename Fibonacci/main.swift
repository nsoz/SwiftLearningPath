func Fibonacci(_ last : Int)-> Int{
    if last <= 0{
        return 0
    }else if last == 1 || last == 2{
        return 1
    }
    var x = 1
    var y = 1;
    var z = 0
    var res = 0;
    for _ in 2..<last{
        z = x + y
        res = z
        x = y
        y = z
        z = 0
    }
    return res
}


func main(){
    print("Which element in the Fibonacci pattern do you want to learn about? \n Enter the element order : ")
    guard let num = readLine() else{
        print("num is empty")
        return
    }
    if let x = Int(num){
        print(Fibonacci(x))
    }
}

main()