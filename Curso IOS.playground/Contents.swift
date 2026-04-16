import UIKit

var greeting = "Hello, playground"
var name = "Diego" //variable
let age = 23 //constante
print(name)

// Tipos de variables
// Variables Char: solo permite guardar un caracter
var symbol: Character = "a"

var symbol2: Character = "\u{2665}"
print(symbol2)

//String o cadena de texto
var dogName: String = "Canela"

//Int nuemro entero
var year: Int = 2026

//Float numero decimales soporta 38 decimales
var piFloat: Float = 3.14159

//Double soporta mas decimales que float
var pidOUBLE: Double = 3.14159265359

//Bool
var imHappy: Bool = true
var imNotHappy: Bool = false

//<Operaciones>

//Operadores aritmeticos

var a:Int = 5
var b:Int = 10

var result = a + b //Suma

var subtraction = a - b//Resta

var multiplication = a * b//Multiplicacion

var division = a / b// division

var module = a % b// modulo

// Operadores de asignación
// estas trabajan sobre la misma variable
var example = 5
example += 10 //Suma
example -= 10 //Resta
example *= 10 //Multiplicación
example /= 10 //Division
example %= 10 //Modulo

//Operadores logicos bool
let age2 = 30

let isoLDER = age2 > 18//True
let isYounger = age2 < 18//False
let isEqual = age2 == 30//True
let isNotEqual = age2 != 30//False
let isGreaterOrEqual = age2 >= 30//True
let isLessOrEqual = age2 <= 30//True

let isSunny: Bool = true
let temeperature: Int = 25

let isPleasant = isSunny && temeperature > 25//AND
let goToBeach: Bool = temeperature > 25 || isSunny//OR
let wearHat: Bool = !isSunny//diferente

//<Conversiones>
let intergernumber: Int = 34
let decimalNumber: Double = 25.65
let superNumberDouble = Double(intergernumber) + decimalNumber//Convertri a decimal
let superNumberInt = intergernumber + Int(decimalNumber)// convertir a int

/**
 Ejercio 1
 Registro de asitencia: Decalra una variable asistencias y asignale un número de asistencias a una clase.
 Declara una variable total classes y asiganle el numero total a clases.
 calcula el procentaje de aistencias utilizando la formula: pORCENTAJE = (asitencias/ TotalClases) * 100
 */

var Asitencias = 10
var TotalClases = 20

var porcentaje = (Double(Asitencias)/Double(TotalClases)) * 100
print(porcentaje)

/** Ejercio 2
Calcula el IMC:
Declara dos variables: peso y altura
Calcula el imc utilizando la formula: IMC = peso/altura * altura
 */

var peso: Double = 70
var altura: Double = 1.75

var imc = peso / pow(altura, 2)
print(imc)

/**Cálculo de descuento
 Declara dos variables: PrecioOriginal y PorcentajeDescuento
 Calcula el presio despues del descuento utilizando la formula: PrecioDesceunto = PrecioOrgina - (Precion original * Porcentajedescuento l 100)
 Imprime el presio original y el precio con descuento
 */

var PrecioOriginal: Double = 150
var porcentajeDescuento: Double = 15

var PrecioDescuento = PrecioOriginal - (PrecioOriginal * (porcentajeDescuento / 100))
print("El precio del producto original es de $\(PrecioOriginal) y el precio con descuento es de: $\(PrecioDescuento)")

//Funciones
func showMyName() {
    print("Hola, es mi primera funcion")
}
showMyName()

func showMyCustonName(nombre: String) {
    print("Hola \(nombre)")
}

showMyCustonName(nombre: "Diego")

func calculate(a: Int, b: Int) {
    let result = a + b
    print("El resultado es \(result)")
}

calculate(a: 3, b: 7)

func calculate2(_ a: Int,_ b: Int) {
    let result = a + b
    print("El resultado es \(result)")
}

calculate2(13, 7)

func calculate3(a: Int, b: Int) -> Int{
    let result = a + b
    return result
}

let mySuperRersult: Int = calculate3(a: 3, b: 7)

print(mySuperRersult)

//IF-ELSE condicionales

let userAge = 19

if userAge >= 18 {
    print("Eres mayor de edad")
}else{
    print("Eres menor de edad")
}

func greeting(hour: Int) {
    if hour < 12 {
        print("buenos Días")
    }else if  hour < 18{
        print("Buenas Tardes")
    }else {
        print("Buenas Noches")
    }
}

greeting(hour: 20)

func getMonth(month: Int) {
    if month == 1 {
        print("Enero")
    }else if month == 2 {
        print("Febrero")
    }else if month == 3 {
        print("Marzo")
    }else if month == 4 {
        print("Abril")
    }else if month == 5 {
        print("Mayo")
    }else if month == 6 {
        print("Junio")
    }else if month == 7 {
        print("Julio")
    }else if month == 8 {
        print("Agosto")
    }else if month == 9 {
        print("Septiembre")
    }else if month == 10 {
        print("Octumbre")
    }else if month == 11 {
        print("Noviembre")
    }else if month == 12 {
        print("Diciembre")
    }else {
        print("Ese mes no existe")
    }
}

getMonth(month: 6)

//<Switch>

func getMonthWithSwitch(_ month: Int) {
    switch month {
    case 1: print("Enero")
    case 2: print("Febrero")
    case 3: print("Marzo")
    case 4: print("Abril")
    case 5: print("Mayo")
    case 6: print("Junio")
    case 7: print("Julio")
    case 8: print("Agosto")
    case 9: print("Septiembre")
    case 10: print("Octubre")
    case 11: print("Nombiembre")
    case 12: print("Diciembre")
    default: print("Numero Invalido")
    }
}

getMonthWithSwitch(13)

func getTrimestre(_ month: Int) {
    switch month {
    case 1, 2, 3: print("Primer trimestre")
    case 4, 5, 6: print("Segundo trimestre")
    case 7, 8, 9: print("Tercer trimestre")
    case 10, 11, 12: print("Cuarto trimestre")
    default: print("Numero Invalido")
    }
}

getTrimestre(6)

func getSemestre(_ month: Int) {
    switch month {
    case 1...6: print("Primer semestre")
    case 7...12: print("Segundo semestre")
    default: print("Numero Invalido")
    }
}

getSemestre(10)
/**Ejercicio 4
 Calcula el area de un círculo
 Crea una funcion que reciba el radio de un círculo y devuelva su área (PI * RADIO * RADIO).
 Luego pinta el resultado por pantalla
 */

func areaCirculo (_ radio: Double) -> Double {
    return Double.pi * pow(radio, 2)
}
let resultArea = areaCirculo(10)
print("El area de un circulo con radio 10 es igual a \(resultArea)")

/**Ejercicio 5
 Crea una funcion que reciba un número y con la ayuda de un IF pinte en pantalla si el número es
 positivo, negativo o cero
 */
func numeroPositivoNegativoCero(_ numero: Int) {
    if numero > 0 {
        print("El numero es positivo")
    }else if numero < 0 {
        print("El numero es negativo")
    }else {
        print("El numero es cero")
    }
}

numeroPositivoNegativoCero(-4)

/**Ejercicio 6
 Crea una funcion que reciba un número y con la ayuda de un Switch pinte en pantalla si el número es
 positivo, negativo o cero
 */

func switchPositivoNegativoCero(_ numero: Int) {
    switch numero {
    case let x where x > 0: print("El numero es positivo")
    case let x where x < 0: print("El numero es negativo")
    default : print("El numero es cero")
    }
}

switchPositivoNegativoCero(100)

//<Arrays>
let names: [String] = ["Diego", "Pepe", "Fulanito", "Manolo"]
print(names[2])//accede a la posicion

var daysOfWeek: [String] = ["Lunes", "Martes", "Miercoles", "Jueves", "Viernes", "Sabado", "Domingo"]
print(daysOfWeek[3])
print(daysOfWeek)

daysOfWeek[3] = "Juebebes" //sintaxis para cambiar el valor de una posicion
print(daysOfWeek)

daysOfWeek.remove(at: 0)// elimina el valor de la posicion dada
print(daysOfWeek)

daysOfWeek.append("Olioli")//se agrega un valor al final del array
print(daysOfWeek)

//<Bucles>
var daysOfWeek2: [String] = ["Lunes", "Martes", "Miercoles", "Jueves", "Viernes", "Sabado", "Domingo"]
// for
for i in daysOfWeek2 {
    print("El dia de hoy es: \(i)")
}
//for con condicion
for i in daysOfWeek2 {
    if i == "Jueves" {
        print("El dia jueves esta en el listado")
    }
}
//while
var count = 0
while count < 10 {
    print("El valor es: \(count)")
    count += 1
}
// repeat while similar a un do while
var coun2 = 5
repeat {
    print("Pepe")
}while coun2 < 0 //aunque este no se cumpla se repita una sola vez
// for con break
for i in daysOfWeek2 {
    if i == "Jueves" {
        print("Es jueves")
        break //este detiene el ciclo
    }else {
        print("No es jueves")
    }
}
//for
for i in daysOfWeek2 {
    print("------------")
    if i == "Jueves" {
        print("Es jueves")
        continue //este salta a la siguiente vuelta saltandose el resto de lineas
    }
    print("xxxxxxxxxxxx")
}
/**Ejercico 7
 Escribe una funcion que reciba un numero e imprima su tabla de multiplicar del 1 al 10
 */

func multTable(_ num: Int) {
    for i in 1...10 {
        print("\(num) x \(i) = \(num * i)")
    }
}
multTable(6)

/**Ejercic 8
 Escribe un programa que calcule la suma de todos los números pares del 1 al 100 y muestre el resultado.
 */

func evenSum() -> Int {
    var sum: Int = 0
    for i in 1...100 {
        if i % 2 == 0 {
            sum += i
        }
    }
    return sum
}

print(evenSum())

/** Ejercio 9
 Escribe una funcion que cuente el numero de vocales en una palabra y lo pinte
 */

func vocalCounter(_ text: String) {
    var totalVocal: Int = 0
    for caracter in text.lowercased() {
        switch caracter {
        case "a", "e", "i", "o", "u": totalVocal += 1
        default: continue
        }
    }
    print("El numero de vocales es de: \(totalVocal)")
}

vocalCounter("pagaracutirimicuaro")

//<tuplas es una variable que puede tener muchos tipos de variables>
var tupla = ("Diego", 23, true,  "Calle casa", 550000123, 1.80)

print(tupla.3)//froma de acceder a la tuppla

//Diccionario
var dicc:[String: Any] = ["name": "Diego", "age": 31, "ImHappy": false, "addres": "mi casa"]

var myDicsName = dicc["name"] as? String ?? "No hay nombre"
print(myDicsName)

//froma para recorre un dicionario
for (key, value) in dicc {
    print("la clave \(key) contiene \(value)")
}

//<Nulabilidad>
/**
 Esto se refiere que a que las variables no pueden contener un vsalor, considerandose nulas
 esto nos ayuda para agregar valores que se agregan despues de que se obtengan datos de interes etc..
 */
var noNula: String = "Loquesea"

var variableNuala: String? = nil //esta permite valores opcionales

func ejemploNil(_ text: String) {
    //me da igual
}
ejemploNil(noNula)
ejemploNil(variableNuala ?? "No hay nada")// se esta varibale no tiene valor ?? "te asigno este por el momento"
// ejemploNil(variableNuala!) si non hay valor rompe la aplicación porque afirmas que hay un valor en la variable

func ejemploNil2(_ text: String?) {
    if let example = text {
        print(example)
    }else {
        print("Introduce un nombre para continuar")
    }
    
    guard let example2 = text else {
        return
    }
    
    print("Hola \(example2)")
}

ejemploNil2(noNula)
ejemploNil2(variableNuala)

//<clases y structs>
//CLASES

class Persona {
//Atributos
    var name: String
    var age: Int
//CONSTRUCTOR
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
//funciones
    func greetings() {
        print("Hola, soy \(name) y tengo \(age) años.")
    }
}
//Instanceas
var diego:Persona = Persona(name: "Enrique", age: 23)//se instancea la clase ya que se llama el contructor
var pepe:Persona = Persona(name: "Pepito", age: 86)

diego.greetings()
pepe.greetings()

//STRUCTS
//es similar a una tupla
//sigue la froma de la clase

struct ExampleStrut {
    var name: String
    var age: Int
}

var exampleStruct: ExampleStrut = ExampleStrut(name: "Diego", age: 23)
