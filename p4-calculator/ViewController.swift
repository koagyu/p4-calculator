//
//  ViewController.swift
//  p4-calculator
//
//  Created by Istvan Kohalmi on 2025. 08. 23..
//

import UIKit

class ViewController: UIViewController {
    
    enum operation {
        case none
        case add
        case subtract
        case multiply
        case divide
    }
    
    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var errorMessage: UILabel!
    
    var result: Decimal = 0
    var memory: Decimal = 0
    var currentOperation = operation.none
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        writeResult()
        clearErrorMessage()
    }
    
    @IBAction func acButtonPressed(_ sender: Any) {
        clearErrorMessage()
        result = 0
        currentOperation = .none
        writeResult()
    }
    
    @IBAction func negateButtonPressed(_ sender: Any) {
        clearErrorMessage()
        if memory != 0 {
            if "\(memory)".count >= 10 {
                errorMessage.text = "Memory too long!"
            }
            memory = -memory
            writeMemory()
        }
    }
    
    @IBAction func percentButtonPressed(_ sender: Any) {
        clearErrorMessage()
        if currentOperation == .multiply {
            guard var input = Decimal(string: resultLabel.text!) else { return };
            input *= 0.01
            let nextMemory = input * memory
            if "\(nextMemory)".count >= 10 {
                errorMessage.text = "Result too long!"
                return
            }
            memory = nextMemory
            writeMemory()
        }
        else if currentOperation == .add {
            guard var input = Decimal(string: resultLabel.text!) else { return };
            input *= 0.01
            let nextMemory = (input+1) * memory
            if "\(nextMemory)".count >= 10 {
                errorMessage.text = "Result too long!"
                return
            }
            memory = nextMemory
            writeMemory()
        }
        else if currentOperation == .subtract {
            guard var input = Decimal(string: resultLabel.text!) else { return };
            input *= 0.01
            let nextMemory = (1-input) * memory
            if "\(nextMemory)".count >= 10 {
                errorMessage.text = "Result too long!"
                return
            }
            memory = nextMemory
            writeMemory()
        }
    }
    
    @IBAction func button1Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 1 : Decimal(string: resultLabel.text!+"1")!
        writeMemory()
    }
    
    @IBAction func button2Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 2 : Decimal(string: resultLabel.text!+"2")!
        writeMemory()
    }
    
    @IBAction func button3Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 3 : Decimal(string: resultLabel.text!+"3")!
        writeMemory()
    }
    
    @IBAction func button4Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 4 : Decimal(string: resultLabel.text!+"4")!
        writeMemory()
    }
    
    @IBAction func button5Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 5 : Decimal(string: resultLabel.text!+"5")!
        writeMemory()
    }
    
    @IBAction func button6Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 6 : Decimal(string: resultLabel.text!+"6")!
        writeMemory()
    }
    
    @IBAction func button7Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 7 : Decimal(string: resultLabel.text!+"7")!
        writeMemory()
    }
    
    @IBAction func button8Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 8 : Decimal(string: resultLabel.text!+"8")!
        writeMemory()
    }
    
    @IBAction func button9Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        memory = memory == 0 ? 9 : Decimal(string: resultLabel.text!+"9")!
        writeMemory()
    }
    
    @IBAction func button0Pressed(_ sender: Any) {
        clearErrorMessage()
        if checkLength() {
            errorMessage.text = "Memory too long!"
            return
        }
        if !resultLabel.text!.isEmpty {
            memory = 0
        }
        else {
            memory *= 10
        }
        writeMemory()
    }
    
    @IBAction func divideButtonPressed(_ sender: Any) {
        clearErrorMessage()
        if currentOperation != .none {
            resultButtonPressed(self)
        }
        else {
            result = memory
            writeResult()
        }
        currentOperation = .divide
    }
    
    @IBAction func multiplyButtonPressed(_ sender: Any) {
        clearErrorMessage()
        if currentOperation != .none {
            resultButtonPressed(self)
        }
        else {
            result = memory
            writeResult()
        }
        currentOperation = .multiply
    }
    
    @IBAction func subtractButtonPressed(_ sender: Any) {
        clearErrorMessage()
        if currentOperation != .none {
            resultButtonPressed(self)
        }
        else {
            result = memory
            writeResult()
        }
        currentOperation = .subtract
    }
    
    @IBAction func addButtonPressed(_ sender: Any) {
        clearErrorMessage()
        if currentOperation != .none {
            resultButtonPressed(self)
        }
        else {
            result = memory
            writeResult()
        }
        currentOperation = .add
    }
    
    @IBAction func resultButtonPressed(_ sender: Any) {
        if currentOperation == .divide {
            if memory == 0 {
                errorMessage.text = "Cannot divide by zero!"
            }
            else {
                let nextResult = result / memory
                let nextMemoryString = "\(nextResult)"
                if nextMemoryString.count >= 10 {
                    errorMessage.text = "Result too long!"
                    return
                }
                
                result = Decimal(string: nextMemoryString)!
                writeResult()
            }
        }
        else if currentOperation == .subtract {
            let nextResult = result - memory
            let nextMemoryString = "\(nextResult)"
            if nextMemoryString.count >= 10 {
                errorMessage.text = "Result too long!"
                return
            }
            
            result = Decimal(string: nextMemoryString)!
            writeResult()
        }
        else if currentOperation == .add {
            let nextResult = result + memory
            let nextMemoryString = "\(nextResult)"
            if nextMemoryString.count >= 10 {
                errorMessage.text = "Result too long!"
                return
            }
            
            result = Decimal(string: nextMemoryString)!
            writeResult()
        }
        else if currentOperation == .multiply {
            let nextResult = result * memory
            let nextMemoryString = "\(nextResult)"
            if nextMemoryString.count >= 10 {
                errorMessage.text = "Result too long!"
                return
            }
            
            result = Decimal(string: nextMemoryString)!
            writeResult()
        }
    }
    
    
    @IBAction func decimalPointPressed(_ sender: Any) {
        if checkLength() {
            return
        }
        if !resultLabel.text!.contains(".") {
            resultLabel.text! += "."
        }
    }
    
    func resetMemory() {
        result = 0
        writeResult()
    }
    
    func writeResult() {
        memory = 0
        currentOperation = .none
        resultLabel.text = "\(result)"
    }
    
    func writeMemory() {
        resultLabel.text = "\(memory)"
    }
    
    func checkLength() -> Bool {
        return resultLabel.text!.count >= 10
    }
    
    func clearErrorMessage() {
        errorMessage.text = ""
    }
}

