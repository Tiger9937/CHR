import UIKit

class FORGETPASSWORD_CHOOSEACCOUNT_CNT:UIView{
    // MARK: sub view
    let titleLabel: UILabel = {
        let label = UILabel()
            label.translatesAutoresizingMaskIntoConstraints = false
            label.text = "Choose Existing Account"
            label.font = .systemFont(ofSize: 16, weight: .bold)
            label.textColor = APPCOLOR.ContentColor
           // label.backgroundColor = .systemCyan
           return label
    }()
    
    let descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Continue using an existing account "
        label.font = .systemFont(ofSize: 10, weight: .regular)
        label.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.8)
        label.numberOfLines = 2
        label.lineBreakMode = .byClipping
        return label
    }()
    
    let accountIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "person.2")
        imageView.tintColor =  APPCOLOR.ContentColor
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    let arrowIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "arrow.right.circle.fill")
        imageView.tintColor = APPCOLOR.ContentColor
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    // MARK: Callback
    var onselfClick:(()->Void)?
    
    init() {
        super.init(frame: .zero)
        Configur()
        AddTabGesture()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func Configur() {
        
            translatesAutoresizingMaskIntoConstraints = false
            backgroundColor = APPCOLOR.LayoutToperColor
            layer.cornerRadius = 35
            
            
            // Add subviews
            [ accountIcon, titleLabel, descriptionLabel, arrowIcon ].forEach { addSubview($0) }
            NSLayoutConstraint.activate([
                accountIcon.leadingAnchor.constraint( equalTo: leadingAnchor, constant: 20),
                accountIcon.topAnchor.constraint(equalTo: topAnchor , constant: 13 ),
                accountIcon.widthAnchor.constraint(equalToConstant: 27),
                accountIcon.heightAnchor.constraint(equalToConstant: 27),

                // MARK: - Title Label
                titleLabel.leadingAnchor.constraint( equalTo: accountIcon.trailingAnchor, constant: 5 ),
                titleLabel.topAnchor.constraint( equalTo: topAnchor, constant: 17 ),
                // MARK: - Description Label

                descriptionLabel.leadingAnchor.constraint( equalTo: titleLabel.leadingAnchor ),
                descriptionLabel.trailingAnchor.constraint(equalTo: arrowIcon.leadingAnchor , constant: -5),
                descriptionLabel.topAnchor.constraint( equalTo: titleLabel.bottomAnchor , constant: 5 ),

                // MARK: - Arrow Icon

                arrowIcon.trailingAnchor.constraint( equalTo: trailingAnchor, constant: -15 ),
                arrowIcon.centerYAnchor.constraint( equalTo: centerYAnchor ),

                arrowIcon.widthAnchor.constraint(equalToConstant: 30),
                arrowIcon.heightAnchor.constraint(equalToConstant: 30),

            ])
        
    }
    
    
    private func AddTabGesture(){
        let tap = UITapGestureRecognizer(
                target: self,
                action: #selector(HandleTap)
        )
        
        addGestureRecognizer(tap)
        isUserInteractionEnabled = true
    }
    
    @objc func HandleTap(){
        
        UIView.animate(
               withDuration: 0.20,
               animations: {
                   self.transform = CGAffineTransform(scaleX: 0.80, y: 0.80)
               },
               completion: { _ in

                   UIView.animate(withDuration: 0.20) {
                       self.transform = .identity
                   }
               }
        )
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [self] in
            onselfClick?()
        }
    }
    
}

class FORGETPASSWORD_DIVIDER_CNT:UIView {

    var Title:String
    // MARK: - Init
    init(title:String) {
        Title = title
        super.init(frame: .zero)
        setup()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Subviews
    private let label: UILabel = {
        let l = UILabel()
        l.translatesAutoresizingMaskIntoConstraints = false
        l.font = .systemFont(ofSize: 13, weight: .medium)
        l.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.3)
        l.textAlignment = .center
        l.setContentHuggingPriority(.required, for: .horizontal)
        l.setContentCompressionResistancePriority(.required, for: .horizontal)
        return l
    }()
    
    private let leftLine: UIView = {
        let line = UIView()
        line.translatesAutoresizingMaskIntoConstraints = false
        line.backgroundColor = APPCOLOR.ContentColor.withAlphaComponent(0.3)
        line.layer.cornerRadius = 1
        return line
    }()

    private let rightLine: UIView = {
        let line = UIView()
        line.translatesAutoresizingMaskIntoConstraints = false
        line.backgroundColor = APPCOLOR.ContentColor.withAlphaComponent(0.3)
        line.layer.cornerRadius = 1
        return line
    }()

    // MARK: - Setup

    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false
        [leftLine ,label , rightLine].forEach{ addSubview($0) }
        label.text = Title
        NSLayoutConstraint.activate([
            
            leftLine.leadingAnchor.constraint(equalTo: leadingAnchor ),
            leftLine.trailingAnchor.constraint(equalTo: label.leadingAnchor , constant: -10),
            leftLine.heightAnchor.constraint(equalToConstant: 1),
            leftLine.centerYAnchor.constraint(equalTo: centerYAnchor),

            
            label.centerXAnchor.constraint(equalTo: centerXAnchor),
            label.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            rightLine.leadingAnchor.constraint(equalTo: label.trailingAnchor , constant: 10),
            rightLine.trailingAnchor.constraint(equalTo: trailingAnchor),
            rightLine.heightAnchor.constraint(equalToConstant: 1),
            rightLine.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        
    }
}

class FORGETPASSWORD_INPUTS_CNT:UIView , UITextFieldDelegate{
    // remove extar space after writing email
    
    private let EmailFild: UITextField = {
        let fild = UITextField()
        fild.translatesAutoresizingMaskIntoConstraints = false
        fild.keyboardType = .emailAddress
        fild.autocapitalizationType = .none
        fild.autocorrectionType = .no
        fild.textColor = APPCOLOR.ContentColor
        return fild
    }()
    
    private let NewpasswordFild: UITextField = {
        let fild = UITextField()
        fild.translatesAutoresizingMaskIntoConstraints = false
        fild.keyboardType = .default
        fild.isSecureTextEntry = true
        fild.textColor = APPCOLOR.ContentColor
        fild.textContentType = .newPassword
        fild.isUserInteractionEnabled = true
        return fild
    }()
   
    
    private let ReenterpasswordFild: UITextField = {
        let fild = UITextField()
        fild.translatesAutoresizingMaskIntoConstraints = false
        fild.keyboardType = .default
        fild.isSecureTextEntry = false
//        fild.textContentType = .newPassword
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
        BTN.setTitle("Verify Email", for: .normal)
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
    
    //  MARK: CALL back
    var onVarificationClick:((_ Emailid:String , _ Password:String , _ Conformedpassword:String , _ Informinglabel:UILabel)->Void)?
    
    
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
        VarifyButton.addTarget(self, action: #selector(HendelVarifyButtonClick), for: .touchUpInside)
        translatesAutoresizingMaskIntoConstraints = false
        styleInput(EmailFild, placeholder: "Enter Email")
        styleInput(NewpasswordFild, placeholder: "Enter New password")
        styleInput(ReenterpasswordFild, placeholder: "Re Enter New password")
        [EmailFild , ReenterpasswordFild , VarifyButton , Informinglabel , LoginRedirect , NewpasswordFild , Coppylabel ].forEach{addSubview($0)}
        NewpasswordFild.delegate = self
        NewpasswordFild.addTarget(self, action: #selector(PasswordTextChanged), for: .editingChanged)
        // Password field width options
        NormalPasswordConstraint = NewpasswordFild.trailingAnchor.constraint(
            equalTo: trailingAnchor
        )
        CopyPasswordConstraint = NewpasswordFild.trailingAnchor.constraint(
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
            EmailFild.topAnchor.constraint(equalTo: topAnchor),
            EmailFild.leadingAnchor.constraint(equalTo: leadingAnchor ),
            EmailFild.trailingAnchor.constraint(equalTo: trailingAnchor ),
            EmailFild.heightAnchor.constraint(equalToConstant: 50),
            
            NewpasswordFild.topAnchor.constraint(equalTo: EmailFild.bottomAnchor , constant: 20),
            NewpasswordFild.leadingAnchor.constraint(equalTo: leadingAnchor ),
            NewpasswordFild.heightAnchor.constraint(equalToConstant: 50),
            
            Coppylabel.topAnchor.constraint( equalTo: EmailFild.bottomAnchor, constant: 25 ),
            Coppylabel.leadingAnchor.constraint(equalTo:NewpasswordFild.trailingAnchor ),
            Coppylabel.trailingAnchor.constraint( equalTo: trailingAnchor , constant: 5),
            
            ReenterpasswordFild.topAnchor.constraint(equalTo: NewpasswordFild.bottomAnchor , constant: 20),
            ReenterpasswordFild.leadingAnchor.constraint(equalTo: leadingAnchor),
            ReenterpasswordFild.trailingAnchor.constraint(equalTo: trailingAnchor),
            ReenterpasswordFild.heightAnchor.constraint(equalToConstant: 50),
            
            
            Informinglabel.topAnchor.constraint(equalTo: ReenterpasswordFild.bottomAnchor , constant: 20),
            Informinglabel.leadingAnchor.constraint(equalTo: leadingAnchor , constant: 10),
            
            LoginRedirect.topAnchor.constraint(equalTo: ReenterpasswordFild.bottomAnchor , constant: 13),
            LoginRedirect.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -10),
            
            
            VarifyButton.topAnchor.constraint(equalTo: Informinglabel.bottomAnchor , constant: 20),
            VarifyButton.leadingAnchor.constraint(equalTo: leadingAnchor , constant: 25),
            VarifyButton.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -25),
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
    
    @objc func HendelVarifyButtonClick(){
        
        Informinglabel.text = "Enter: "
        var MissingFields: [String] = []
        
        if (EmailFild.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true ){
            MissingFields.append("Email")
        }else{
            let email = EmailFild.text!.trimmingCharacters(in: .whitespacesAndNewlines)
            let EmailRegex = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
            let isEmailValid = NSPredicate(format: "SELF MATCHES %@", EmailRegex)
                    .evaluate(with: email)
            if !isEmailValid {
                Informinglabel.text = "Enter a valid Email"
                Informinglabel.textColor = .systemRed
                DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [self] in
                    Informinglabel.text = "if don't know your password"
                    Informinglabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
                }
                return
            }
        }

        if NewpasswordFild.text?.isEmpty ?? true {
            MissingFields.append("Password")
        }
        
        if ReenterpasswordFild.text?.isEmpty ?? true {
            MissingFields.append("Re-Enter")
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
        
        if(NewpasswordFild.text != ReenterpasswordFild.text){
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
                onVarificationClick?(EmailFild.text ?? "",
                                     NewpasswordFild.text ?? "",
                                     ReenterpasswordFild.text ?? "", Informinglabel
                )
            }
        }
        
        
    }
    
    @objc private func PasswordTextChanged() {
        if(NewpasswordFild.text != ""){
            UIView.animate(withDuration: 0.35) {
                self.NormalPasswordConstraint.isActive = false
                self.CopyPasswordConstraint.isActive = true
                Coppylabel.isHidden = false
                self.layoutIfNeeded()
            }
        }else if(NewpasswordFild.text == ""){
            UIView.animate(withDuration: 0.35) {
                    CopyPasswordConstraint.isActive = false
                    NormalPasswordConstraint.isActive = true
                    self.layoutIfNeeded()
                }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [self] in
                Coppylabel.isHidden = true
            }
        }

      }
        
    @objc private func HandelCoppy() {

        UIPasteboard.general.string = NewpasswordFild.text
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
    
    func textFieldDidChangeSelection(_ textField: UITextField){
        if(NewpasswordFild.text != ""){
            UIView.animate(withDuration: 0.35) {
                self.NormalPasswordConstraint.isActive = false
                self.CopyPasswordConstraint.isActive = true
                Coppylabel.isHidden = false
                self.layoutIfNeeded()
            }
        }else if(NewpasswordFild.text == ""){
            UIView.animate(withDuration: 0.35) {
                    CopyPasswordConstraint.isActive = false
                    NormalPasswordConstraint.isActive = true
                    self.layoutIfNeeded()
                }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [self] in
                Coppylabel.isHidden = true
            }
        }
    }

//        Coppylabel.isHidden = false
//        NSLayoutConstraint.activate([
//            NewpasswordFild.trailingAnchor.constraint( equalTo: trailingAnchor ),
//        ])
//        Coppylabel.removeFromSuperview()
    }

// Switch constraints
//NormalPasswordConstraint.isActive = false
//CopyPasswordConstraint.isActive = true
//
//} else {
//
//// Hide Copy button
//Coppylabel.removeFromSuperview()
//
//// Restore full-width password field
//CopyPasswordConstraint.isActive = false
//NormalPasswordConstraint.isActive = true
//}

// MARK: After selected user this CNT well apper
    class FORGETPASSWORD_AFTERCHOOSEACOUNT_CNT:UIView{
        
        // MARK: - Init
        init(Email: String , Username:String , Profileimg:String)  {
            super.init(frame: .zero)
            Configur(email: Email,username: Username,Profileimg: Profileimg)
        }
        
        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
        
        var onClickDelete:(()->Void)?
        
        // MARK: - subviews
        let UsernameLabel: UILabel = {
            let label = UILabel()
            label.translatesAutoresizingMaskIntoConstraints = false
            label.font = .systemFont(ofSize: 16, weight: .bold)
            label.textColor = APPCOLOR.ContentColor
            // label.backgroundColor = .systemCyan
            return label
        }()
        
        let EmailLabel: UILabel = {
            let label = UILabel()
            label.translatesAutoresizingMaskIntoConstraints = false
            label.font = .systemFont(ofSize: 10, weight: .regular)
            label.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.8)
            label.numberOfLines = 2
            label.lineBreakMode = .byClipping
            return label
        }()
        
        private let ProfileImage: UIImageView = {
            let imageView = UIImageView()
            imageView.translatesAutoresizingMaskIntoConstraints = false
            imageView.contentMode = .scaleAspectFill
            imageView.clipsToBounds = true
            imageView.layer.cornerRadius = 25
            // Border
            imageView.layer.borderWidth = 1.5
            imageView.layer.borderColor = APPCOLOR.ContentColor.withAlphaComponent(0.3).cgColor
            return imageView
        }()
        
        let DeleteBTN: UIButton = {
            let button = UIButton(type: .system)
            button.translatesAutoresizingMaskIntoConstraints = false
            button.setImage( UIImage(systemName: "xmark.circle.fill"), for: .normal)
            button.tintColor = APPCOLOR.ContentColor
            button.imageView?.contentMode = .scaleAspectFit
            return button
        }()
        
        
        private func Configur( email: String, username: String, Profileimg: String ) {
            
            translatesAutoresizingMaskIntoConstraints = false
            layer.cornerRadius = 20
            clipsToBounds = true
            
            
            // MARK: - Labels
            
            UsernameLabel.text = username
            EmailLabel.text = email
            
            UsernameLabel.numberOfLines = 1
            UsernameLabel.lineBreakMode = .byTruncatingTail
            
            EmailLabel.numberOfLines = 1
            EmailLabel.lineBreakMode = .byTruncatingTail
            
            // MARK: - Add Subviews
            [UsernameLabel, EmailLabel, ProfileImage, DeleteBTN].forEach { addSubview($0) }
            
            DeleteBTN.addTarget(self, action: #selector(HendelDelete), for: .touchUpInside)

            // MARK: - Constraints
            
            NSLayoutConstraint.activate([
                
                // Profile Image
                ProfileImage.leadingAnchor.constraint( equalTo: leadingAnchor, constant: 15 ),
                ProfileImage.centerYAnchor.constraint( equalTo: centerYAnchor),
                
                ProfileImage.widthAnchor.constraint(equalToConstant: 50),
                ProfileImage.heightAnchor.constraint( equalToConstant: 50),
                
                // Username
                UsernameLabel.leadingAnchor.constraint( equalTo: ProfileImage.trailingAnchor, constant: 12 ),
                UsernameLabel.trailingAnchor.constraint( equalTo: DeleteBTN.leadingAnchor, constant: -10 ),
                UsernameLabel.bottomAnchor.constraint( equalTo: centerYAnchor , constant: 2),
                
                // Email
                EmailLabel.leadingAnchor.constraint(equalTo: UsernameLabel.leadingAnchor ),
                EmailLabel.trailingAnchor.constraint( equalTo: UsernameLabel.trailingAnchor ),
                EmailLabel.topAnchor.constraint( equalTo: centerYAnchor, constant: 8),
                
                // Delete Icon
                DeleteBTN.trailingAnchor.constraint( equalTo: trailingAnchor, constant: -15 ),
                DeleteBTN.centerYAnchor.constraint( equalTo: centerYAnchor ),
                DeleteBTN.widthAnchor.constraint(equalToConstant: 25),
                DeleteBTN.heightAnchor.constraint( equalToConstant: 25),
                
                // Container minimum height
                heightAnchor.constraint( greaterThanOrEqualToConstant: 85)
            ])
            // MARK: - Download Profile Image
            Task{
                let fileWork = FileDownlode()
                let imgname = await fileWork.ImgDonwlode(URL: Profileimg , SaveType:.Temporary)
    
                await MainActor.run {
                    ProfileImage.image = fileWork.FileDitacter(path: imgname, FileAt: .Temporary)
                }
            }
        }
        
        
        @objc func HendelDelete(){
            UIButton.animate(
                   withDuration: 0.2,
                   animations: {
                       self.DeleteBTN.transform =
                           CGAffineTransform(scaleX: 0.90, y: 0.85)
                   }
               ) { _ in
                   UIButton.animate(withDuration: 0.35) {
                       self.DeleteBTN.transform = .identity
                   }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [self] in
                
                onClickDelete?()
                
            }
            
        }
        
        
    }

    class FORGETPASSWORD_AFTERCHOOSEACOUNT_INPUTS_CNT:UIView , UITextFieldDelegate{
        

        //  MARK: CALL back
        private let dummyview: UITextView = {
            let view = UITextView()
            view.translatesAutoresizingMaskIntoConstraints = false
            view.backgroundColor = .clear
            return view
        }()


        private let Newfildpassword: UITextField = {
            let fild = UITextField()
            fild.translatesAutoresizingMaskIntoConstraints = false
            fild.keyboardType = .default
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

            [dummyview , Newfildpassword , ReenterpasswordFild , VarifyButton , Informinglabel , LoginRedirect  , Coppylabel ].forEach{addSubview($0)}
            
            
            Newfildpassword.addTarget(self, action: #selector(PasswordTextChanged), for: .editingChanged)
            NormalPasswordConstraint = Newfildpassword.trailingAnchor.constraint(
                equalTo: trailingAnchor
            )
            Newfildpassword.delegate = self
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
                dummyview.topAnchor.constraint(equalTo: topAnchor),
                dummyview.leadingAnchor.constraint(equalTo: leadingAnchor),
                dummyview.heightAnchor.constraint(equalToConstant: 1),
                dummyview.trailingAnchor.constraint(equalTo: trailingAnchor),
                
                Newfildpassword.topAnchor.constraint(equalTo: dummyview.bottomAnchor , constant: 15),
                Newfildpassword.leadingAnchor.constraint(equalTo: leadingAnchor ),
                Newfildpassword.trailingAnchor.constraint(equalTo: trailingAnchor),
                Newfildpassword.heightAnchor.constraint(equalToConstant: 50),
                
                ReenterpasswordFild.topAnchor.constraint(equalTo: Newfildpassword.bottomAnchor , constant: 15),
                ReenterpasswordFild.leadingAnchor.constraint(equalTo: leadingAnchor),
                ReenterpasswordFild.trailingAnchor.constraint(equalTo: trailingAnchor),
                ReenterpasswordFild.heightAnchor.constraint(equalToConstant: 50),
                
                Coppylabel.topAnchor.constraint( equalTo: dummyview.bottomAnchor, constant: 25 ),
                Coppylabel.leadingAnchor.constraint(equalTo:Newfildpassword.trailingAnchor ),
                Coppylabel.trailingAnchor.constraint( equalTo: trailingAnchor , constant: 5),
                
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
                    Informinglabel.text = "If Remember password"
                    Informinglabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
                }
                return
            }
            
            if(Newfildpassword.text != ReenterpasswordFild.text){
                Informinglabel.text = "Password not matching each other"
                Informinglabel.textColor = .systemRed
                DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [self] in
                    Informinglabel.text = "If Remember password"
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
                Informinglabel.text = "If Remember password"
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
        
        
        func textFieldDidChangeSelection(_ textField: UITextField){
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
        }
    }


class FORGETPASSWORD_OTHER_CNT:UIView{
    private let Informinglabel: UIView = {
       let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Dont have an account?"
        label.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
        label.font = UIFont.systemFont(ofSize: 13)
        label.textAlignment = .left
        label.numberOfLines = 1
        
       return label
    }()
    
    private let SinginRedirect: UIButton = {
        let BTN = UIButton(type: .system)
        BTN.translatesAutoresizingMaskIntoConstraints = false
        BTN.setTitle("Singup", for: .normal)
        BTN.setTitleColor(.systemBlue, for: .normal)
        BTN.titleLabel?.font = UIFont.boldSystemFont(ofSize: 15)
        return BTN
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func Configur(){
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .brown
        [Informinglabel , SinginRedirect].forEach{addSubview($0)}
        
        NSLayoutConstraint.activate([
            Informinglabel.centerXAnchor.constraint(equalTo: centerXAnchor , constant: -20),
            SinginRedirect.centerYAnchor.constraint(equalTo: centerYAnchor,constant: 7),
            SinginRedirect.leadingAnchor.constraint(equalTo: Informinglabel.trailingAnchor , constant: 10)
        ])
    }
    
}
