import UIKit

class KeyboardTestVC: UIViewController {

    private let FirstTextField: UITextField = {
        let field = UITextField()
        field.translatesAutoresizingMaskIntoConstraints = false
        field.placeholder = "Enter Email"
        field.borderStyle = .roundedRect
        field.keyboardType = .emailAddress
        field.autocorrectionType = .no
        field.autocapitalizationType = .none
        return field
    }()

    private let SecondTextField: UITextField = {
        let field = UITextField()
        field.translatesAutoresizingMaskIntoConstraints = false
        field.placeholder = "Enter Password"
        field.borderStyle = .roundedRect
        field.keyboardType = .default
        field.isSecureTextEntry = true
        return field
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        Configur()
    }

    private func Configur() {

        view.addSubview(FirstTextField)
        view.addSubview(SecondTextField)

        NSLayoutConstraint.activate([

            FirstTextField.centerYAnchor.constraint(
                equalTo: view.centerYAnchor,
                constant: -40
            ),

            FirstTextField.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 30
            ),

            FirstTextField.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -30
            ),

            FirstTextField.heightAnchor.constraint(
                equalToConstant: 55
            ),

            SecondTextField.topAnchor.constraint(
                equalTo: FirstTextField.bottomAnchor,
                constant: 25
            ),

            SecondTextField.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 30
            ),

            SecondTextField.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -30
            ),

            SecondTextField.heightAnchor.constraint(
                equalToConstant: 55
            )

        ])
    }
}
