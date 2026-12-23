class FORGETPASSWORD_AFTERCHOOSEACOUNT_INPUTS_CNT:UIView{
    

    //  MARK: CALL back

    
    
    private let Newfildpassword: UITextField = {
        let fild = UITextField()
        fild.translatesAutoresizingMaskIntoConstraints = false
        fild.keyboardType = .numbersAndPunctuation
        fild.isSecureTextEntry = true
        fild.textColor = APPCOLOR.ContentColor
        fild.textContentType = .newPassword
        fild.isUserInteractionEnabled = true
        return fild
    }()
    
    private let ReenterpasswordFild: UITextField = {
        let fild = UITextField()
        fild.translatesAutoresizingMaskIntoConstraints = false
        fild.keyboardType = .numbersAndPunctuation
        fild.isSecureTextEntry = false
        fild.isUserInteractionEnabled = true
        fild.textColor = APPCOLOR.ContentColor
        fild.textContentType = .givenName
        fild.passwordRules = nil
        return fild
    }()
    
    
    private let VarifyButton: UIButton = {
        let BTN = UIButton(type: .system)
        BTN.translatesAutoresizingMaskIntoConstraints = false
        BTN.translatesAutoresizingMaskIntoConstraints = false
        BTN.setTitle("Reset", for: .normal)
        BTN.setTitleColor(.white, for: .normal)
        BTN.titleLabel?.font = UIFont.boldSystemFont(ofSize: 19)
        BTN.backgroundColor = .systemBlue
        BTN.layer.cornerRadius = 25
        BTN.clipsToBounds = true
        return BTN
    }()
    
    private let Informinglabel: UILabel = {
       let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "If Remember password"
        label.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
        label.font = UIFont.systemFont(ofSize: 13)
        label.textAlignment = .left
        label.numberOfLines = 1
        
       return label
    }()
    
    private let LoginRedirect: UIButton = {
        let BTN = UIButton(type: .system)
        BTN.translatesAutoresizingMaskIntoConstraints = false
        BTN.setTitle("Login?", for: .normal)
        BTN.setTitleColor(.systemBlue, for: .normal)
        BTN.titleLabel?.font = UIFont.boldSystemFont(ofSize: 15)
        return BTN
    }()
    

    
    
    
    private let Coppylabel: UIButton = {
        let BTN = UIButton(type: .system)
        BTN.translatesAutoresizingMaskIntoConstraints = false
        // Button configuration
        var config = UIButton.Configuration.plain()
        config.title = "Copy"
        config.imagePlacement = .top
        config.imagePadding = 5
        config.baseForegroundColor = APPCOLOR.SubContentColor.withAlphaComponent(0.5)

        // Set the title font size here
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = UIFont.systemFont(ofSize: 9, weight: .bold) // Adjust size as needed
            return outgoing
        }

        // Copy icon configuration
        let imageConfig = UIImage.SymbolConfiguration(
            pointSize: 13,
            weight: .regular
        )
        config.image = UIImage(
            systemName: "document.on.document.fill",
            withConfiguration: imageConfig
        )

        BTN.configuration = config
        return BTN
    }()
    
    var onRestClick:(( _ Password:String , _ Conformedpassword:String , _ Informinglabel:UILabel)->Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var NormalPasswordConstraint: NSLayoutConstraint!
    private var CopyPasswordConstraint: NSLayoutConstraint!
    
    private func Configur(){
        VarifyButton.addTarget(self, action: #selector(HandelReset), for: .touchUpInside)
        translatesAutoresizingMaskIntoConstraints = false
        
        styleInput(Newfildpassword, placeholder: "Enter New password")
        styleInput(ReenterpasswordFild, placeholder: "Re Enter New password")

        [ReenterpasswordFild , VarifyButton , Informinglabel , LoginRedirect , Newfildpassword , Coppylabel ].forEach{addSubview($0)}
        
        
        Newfildpassword.addTarget(self, action: #selector(PasswordTextChanged), for: .editingChanged)
        NormalPasswordConstraint = Newfildpassword.trailingAnchor.constraint(
            equalTo: trailingAnchor
        )
        CopyPasswordConstraint = Newfildpassword.trailingAnchor.constraint(
            equalTo: trailingAnchor,
            constant: -60
        )
        sendSubviewToBack(Coppylabel)
        Coppylabel.isHidden = true
        Coppylabel.addTarget(self, action: #selector(HandelCoppy), for: .touchUpInside)
        // Initial state
        NormalPasswordConstraint.isActive = true
        CopyPasswordConstraint.isActive = false
        
        NSLayoutConstraint.activate([

            
            Newfildpassword.topAnchor.constraint(equalTo: topAnchor , constant: 15),
            Newfildpassword.leadingAnchor.constraint(equalTo: leadingAnchor ),
            Newfildpassword.trailingAnchor.constraint(equalTo: trailingAnchor),
            Newfildpassword.heightAnchor.constraint(equalToConstant: 50),
            
            ReenterpasswordFild.topAnchor.constraint(equalTo: Newfildpassword.bottomAnchor , constant: 15),
            ReenterpasswordFild.leadingAnchor.constraint(equalTo: leadingAnchor),
            ReenterpasswordFild.trailingAnchor.constraint(equalTo: trailingAnchor),
            ReenterpasswordFild.heightAnchor.constraint(equalToConstant: 50),
            
            
            Informinglabel.topAnchor.constraint(equalTo: ReenterpasswordFild.bottomAnchor , constant: 20),
            Informinglabel.leadingAnchor.constraint(equalTo: leadingAnchor , constant: 10),
            
            LoginRedirect.topAnchor.constraint(equalTo: ReenterpasswordFild.bottomAnchor , constant: 13),
            LoginRedirect.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -10),
            
            
            VarifyButton.topAnchor.constraint(equalTo: Informinglabel.bottomAnchor , constant: 20),
            VarifyButton.leadingAnchor.constraint(equalTo: leadingAnchor , constant: 50),
            VarifyButton.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -50),
            VarifyButton.heightAnchor.constraint(equalToConstant: 50),
            
            VarifyButton.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
    }
    
    private func styleInput(_ field: UITextField, placeholder: String) {

        field.backgroundColor = APPCOLOR.LayoutToperColor
        field.translatesAutoresizingMaskIntoConstraints = false
        
        field.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [
                .foregroundColor: APPCOLOR.SubContentColor.withAlphaComponent(0.5)
            ]
        )

        field.borderStyle = .none
        field.layer.cornerRadius = 25
        field.clipsToBounds = true

        field.leftView = UIView(
            frame: CGRect(x: 0, y: 0, width: 15, height: 50)
        )

        field.leftViewMode = .always
    }

    @objc func HandelReset(){
        Informinglabel.text = "Enter: "
        var MissingFields: [String] = []

        if Newfildpassword.text?.isEmpty ?? true {
            MissingFields.append("Password")
        }
        
        if ReenterpasswordFild.text?.isEmpty ?? true {
            MissingFields.append("Confirm Password")
        }
        
        if !MissingFields.isEmpty {
            Informinglabel.textColor = .systemYellow
            Informinglabel.text! += MissingFields.joined(separator: " & ")
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [self] in
                Informinglabel.text = "if don't know your password"
                Informinglabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
            }
            return
        }
        
        if(Newfildpassword.text != ReenterpasswordFild.text){
            Informinglabel.text = "Password not matching each other"
            Informinglabel.textColor = .systemRed
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [self] in
                Informinglabel.text = "if don't know your password"
                Informinglabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
            }
            return
        }
        UIButton.animate(
               withDuration: 0.2,
               animations: {
                   self.VarifyButton.transform =
                       CGAffineTransform(scaleX: 0.90, y: 0.85)
               }
           ) { _ in
               UIButton.animate(withDuration: 0.35) {
                   self.VarifyButton.transform = .identity
               }
        }
        if(MissingFields.isEmpty == true){
            Informinglabel.text = "if don't know your password"
            Informinglabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [self] in
                onRestClick?( Newfildpassword.text ?? "",
                            ReenterpasswordFild.text ?? "", Informinglabel
                )
            }
        }
        
    }
    
    @objc private func PasswordTextChanged() {
        if(Newfildpassword.text != ""){
            UIView.animate(withDuration: 0.35) {
                self.NormalPasswordConstraint.isActive = false
                self.CopyPasswordConstraint.isActive = true
                Coppylabel.isHidden = false
                self.layoutIfNeeded()
            }
        }else if(Newfildpassword.text == ""){
            UIView.animate(withDuration: 0.35) {
                    CopyPasswordConstraint.isActive = false
                    NormalPasswordConstraint.isActive = true
                    self.layoutIfNeeded()
                }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [self] in
                Coppylabel.isHidden = true
            }
            
            
    }

    //    Coppylabel.isHidden = false

    //    NSLayoutConstraint.activate([

    //      Newfildpassword.trailingAnchor.constraint( equalTo: trailingAnchor ),

    //    ])

    //    Coppylabel.removeFromSuperview()

      }
    
    @objc private func HandelCoppy() {

        UIPasteboard.general.string = Newfildpassword.text
        // Scale down
        UIView.animate(
            withDuration: 0.15,
            animations: { self.Coppylabel.transform = CGAffineTransform( scaleX: 0.85, y: 0.85 ) },
            completion: { _ in
                // Change icon and title
                self.Coppylabel.setImage( UIImage(systemName: "checkmark.circle.fill"), for: .normal)
                self.Coppylabel.setTitle("Copied", for: .normal)
                // Scale back
                UIView.animate( withDuration: 0.25, delay: 0, usingSpringWithDamping: 0.55,initialSpringVelocity: 0.7
                ) {
                    self.Coppylabel.transform = .identity
                }
            }
        )
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [self] in
            self.Coppylabel.setImage( UIImage(systemName: "document.on.document.fill"), for: .normal)
            self.Coppylabel.setTitle("Copy", for: .normal)
        }
        
       
    }

}
