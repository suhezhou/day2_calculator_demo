import QtQuick
import QtQuick.Controls
import QtQuick.Window

Window {
    id: root
    width: 400
    height: 350
    visible: true
    title: "简易计算器"

    // 将函数放在根元素中，便于所有子对象访问
    function calculate(operation) {
        var a = inputA.text
        var b = inputB.text
        var res = ""
        if (operation === "add")
            res = calculator.add(a, b)
        else if (operation === "subtract")
            res = calculator.subtract(a, b)
        else if (operation === "multiply")
            res = calculator.multiply(a, b)
        else if (operation === "divide")
            res = calculator.divide(a, b)

        resultText.text = "结果: " + res
    }

    function clear() {
        inputA.text = ""
        inputB.text = ""
        resultText.text = "结果: "
    }

    Column {
        anchors.centerIn: parent
        spacing: 12

        TextField {
            id: inputA
            placeholderText: "输入数字 A"
            width: 200
            validator: DoubleValidator {}
        }

        TextField {
            id: inputB
            placeholderText: "输入数字 B"
            width: 200
            validator: DoubleValidator {}
        }

        Row {
            spacing: 10
            Button {
                text: "+"
                onClicked: root.calculate("add")   // 通过 root 调用
            }
            Button {
                text: "-"
                onClicked: root.calculate("subtract")
            }
            Button {
                text: "×"
                onClicked: root.calculate("multiply")
            }
            Button {
                text: "÷"
                onClicked: root.calculate("divide")
            }
            Button {
                text: "C"
                onClicked: root.clear()
            }
        }

        Text {
            id: resultText
            text: "结果: "
            font.pixelSize: 20
            color: "blue"
        }
    }
}
