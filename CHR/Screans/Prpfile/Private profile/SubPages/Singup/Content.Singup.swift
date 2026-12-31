import UIKit
internal import Foundation

class SINGIN_TITLE_CNT: UIView {

    // MARK: Subviews

    let Title = UILabel()
    let BackButton = UIButton(type: .system)
    var onClickBackbutton:(()->Void)?

    // MARK: Initialize

    init(title: String) {
        super.init(frame: .zero)
        Configur(title: title)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: Configuration

    private func Configur(title: String) {

        translatesAutoresizingMaskIntoConstraints = false

        APPCOLOR.CurrentThem()

        // Title
        Title.translatesAutoresizingMaskIntoConstraints = false

        let AttributedTitle = NSMutableAttributedString(string: title)

        AttributedTitle.addAttribute(
            .foregroundColor,
            value: APPCOLOR.ContentColor,
            range: NSRange(location: 0, length: (title as NSString).length)
        )

        let InRange = (title as NSString).range(of: "up")

        if InRange.location != NSNotFound {
            AttributedTitle.addAttribute(
                .foregroundColor,
                value: UIColor.treeGreen,
                range: InRange
            )
        }

        Title.attributedText = AttributedTitle
        Title.textAlignment = .center
        Title.font = UIFont.boldSystemFont(ofSize: 30)

        // Back Button
        BackButton.translatesAutoresizingMaskIntoConstraints = false
        BackButton.setImage(
            UIImage(systemName: "chevron.left"),
            for: .normal
        )
        BackButton.layer.cornerRadius = 20
        BackButton.tintColor = APPCOLOR.ContentColor
        BackButton.contentHorizontalAlignment = .center
        BackButton.backgroundColor = APPCOLOR.LayoutToperColor
        BackButton.addTarget(
            self,
            action: #selector(BackButtonTapped),
            for: .touchUpInside
        )
        addSubview(Title)
        addSubview(BackButton)

        NSLayoutConstraint.activate([

            // Title
            Title.centerXAnchor.constraint(equalTo: centerXAnchor),
            Title.centerYAnchor.constraint(equalTo: centerYAnchor),
            Title.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 50),
            Title.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -10),

            // Back Button
            BackButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            BackButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            BackButton.widthAnchor.constraint(equalToConstant: 40),
            BackButton.heightAnchor.constraint(equalToConstant: 40)

        ])

        
    }
    func ButtonIshide(ishide:Bool){
        BackButton.isHidden = ishide
    }
    @objc private func BackButtonTapped() {
        UIButton.animate(
               withDuration: 0.2,
               animations: {
                   self.BackButton.transform =
                       CGAffineTransform(scaleX: 0.90, y: 0.85)
               }
           ) { _ in
               UIButton.animate(withDuration: 0.35) {
                   self.BackButton.transform = .identity
               }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.40) { [self] in
            onClickBackbutton?()
        }
        
    }
}

// open a potel for resend working area
// Apply the Varifing area click and change somthign while someone click the varification botten


class SINGIN_CNT: UIView {

    // MARK: - Subviews

    let UsernameInput = UITextField()
    let EmailInput = UITextField()
    let PasswordInput = UITextField()
    
    
    let FildINFO = UILabel()

    let SignUpButton = UIButton(type: .system)
    let ForgGotButton = UIButton(type: .system)
    
    var onClickSingup:((_ FildINFO:UILabel , _ email:String ,_ Password:String , _ Username:String)->Void)?
    var onPopup:(()->Void)?

    // MARK: - Initialize
    

    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configuration
    private func Configur() {
        
        translatesAutoresizingMaskIntoConstraints = false
        // Username
        styleInput(UsernameInput, placeholder: "Enter your username")
        UsernameInput.autocapitalizationType = .none
        UsernameInput.autocorrectionType = .no
        UsernameInput.textColor = APPCOLOR.ContentColor
        

        // Email
        styleInput(EmailInput, placeholder: "Enter your email")
        EmailInput.keyboardType = .emailAddress
        EmailInput.autocapitalizationType = .none
        EmailInput.autocorrectionType = .no
        EmailInput.textColor = APPCOLOR.ContentColor

        // Password
        styleInput(PasswordInput, placeholder: "Enter your password")
        PasswordInput.isSecureTextEntry = true
        PasswordInput.textColor = APPCOLOR.ContentColor

        // Forgot Password
        ForgGotButton.translatesAutoresizingMaskIntoConstraints = false
        ForgGotButton.setTitle("Forgot Password?", for: .normal)
        ForgGotButton.setTitleColor(.systemBlue, for: .normal)
        ForgGotButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        
        // Forgot Password Info
        FildINFO.translatesAutoresizingMaskIntoConstraints = false
        FildINFO.text = "if don't know your password."
        FildINFO.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
        FildINFO.font = UIFont.systemFont(ofSize: 12)
        FildINFO.textAlignment = .left
        FildINFO.numberOfLines = 1
        
        
        
        
        let ForgotPasswordStack = UIStackView(
            arrangedSubviews: [FildINFO , ForgGotButton]
        )
        
        ForgotPasswordStack.translatesAutoresizingMaskIntoConstraints = false
        ForgotPasswordStack.axis = .horizontal
        ForgotPasswordStack.alignment = .center
        FildINFO.setContentHuggingPriority(.defaultLow, for: .horizontal)
        ForgGotButton.setContentHuggingPriority(.required, for: .horizontal)
        ForgotPasswordStack.spacing = 8

        addSubview(ForgotPasswordStack)

        // Sign Up Button
        SignUpButton.translatesAutoresizingMaskIntoConstraints = false
        SignUpButton.setTitle("Sign Up", for: .normal)
        SignUpButton.setTitleColor(.white, for: .normal)
        SignUpButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        SignUpButton.backgroundColor = .systemBlue
        SignUpButton.layer.cornerRadius = 25
        SignUpButton.clipsToBounds = true

        // Add Subviews
        addSubview(UsernameInput)
        addSubview(EmailInput)
        addSubview(PasswordInput)
        addSubview(ForgGotButton)
        addSubview(SignUpButton)
        


        // Auto Layout
        NSLayoutConstraint.activate([

            // Username
            UsernameInput.topAnchor.constraint(equalTo: topAnchor),
            UsernameInput.leadingAnchor.constraint(equalTo: leadingAnchor),
            UsernameInput.trailingAnchor.constraint(equalTo: trailingAnchor),
            UsernameInput.heightAnchor.constraint(equalToConstant: 50),

            // Email
            EmailInput.topAnchor.constraint(equalTo: UsernameInput.bottomAnchor, constant: 15),
            EmailInput.leadingAnchor.constraint(equalTo: leadingAnchor),
            EmailInput.trailingAnchor.constraint(equalTo: trailingAnchor),
            EmailInput.heightAnchor.constraint(equalToConstant: 50),

            // Password
            PasswordInput.topAnchor.constraint(equalTo: EmailInput.bottomAnchor, constant: 15),
            PasswordInput.leadingAnchor.constraint(equalTo: leadingAnchor),
            PasswordInput.trailingAnchor.constraint(equalTo: trailingAnchor),
            PasswordInput.heightAnchor.constraint(equalToConstant: 50),

            // Forgot Password
            ForgGotButton.topAnchor.constraint(equalTo: PasswordInput.bottomAnchor, constant: 10),
            ForgGotButton.trailingAnchor.constraint(equalTo: trailingAnchor , constant: 25),
            ForgGotButton.heightAnchor.constraint(equalToConstant: 30),
            ForgGotButton.widthAnchor.constraint( equalTo: widthAnchor, multiplier: 0.5 ),
            
            FildINFO.topAnchor.constraint(equalTo: PasswordInput.bottomAnchor, constant: 10),
            FildINFO.leadingAnchor.constraint(equalTo: leadingAnchor),

            
            
            ForgotPasswordStack.topAnchor.constraint(
                equalTo: PasswordInput.bottomAnchor,
            ),

            ForgotPasswordStack.trailingAnchor.constraint(
                equalTo: trailingAnchor,
            ),

            ForgotPasswordStack.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                
            ),
            // Sign Up
            SignUpButton.topAnchor.constraint(
                equalTo: ForgotPasswordStack.bottomAnchor,
                constant: 10
            ),

            // Sign Up
            SignUpButton.topAnchor.constraint(equalTo: ForgGotButton.bottomAnchor, constant: 15),
            SignUpButton.leadingAnchor.constraint(equalTo: leadingAnchor , constant: 25),
            SignUpButton.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -25),
            SignUpButton.heightAnchor.constraint(equalToConstant: 50),

            // Bottom
            SignUpButton.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        SignUpButton.addTarget(self, action: #selector(HendelSingupClick), for: .touchUpInside)
    }

    // MARK: - Helpers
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
    
    @objc func HendelSingupClick() {
        UIButton.animate(
               withDuration: 0.2,
               animations: {
                   self.SignUpButton.transform =
                       CGAffineTransform(scaleX: 0.90, y: 0.85)
               }
           ) { _ in
               UIButton.animate(withDuration: 0.35) {
                   self.SignUpButton.transform = .identity
               }
        }
        
        
        // when somthing is messing call it
        FildINFO.text = "Enter: "

        var MissingFields: [String] = []

        if (UsernameInput.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true ){
            MissingFields.append("Username")
        }

        if (EmailInput.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true ){
            MissingFields.append("Email")
        }else{
            let email = EmailInput.text!.trimmingCharacters(in: .whitespacesAndNewlines)
            let EmailRegex = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
            let isEmailValid = NSPredicate(format: "SELF MATCHES %@", EmailRegex)
                    .evaluate(with: email)
            if !isEmailValid {
                FildINFO.text = "Enter a valid Email"
                FildINFO.textColor = .systemRed
                DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [self] in
                    FildINFO.text = "if don't know your password"
                    FildINFO.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
                }
                return
            }
        }

        if PasswordInput.text?.isEmpty ?? true {
            MissingFields.append("Password")
        }

        if !MissingFields.isEmpty {
            
            FildINFO.textColor = .systemYellow
            FildINFO.text! += MissingFields.joined(separator: ",")
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [self] in
                FildINFO.text = "if don't know your password"
                FildINFO.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
            }
            return
        }
        
        FildINFO.text = "if don't know your password"
        FildINFO.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
                
        onClickSingup!(FildINFO, EmailInput.text!, PasswordInput.text!, UsernameInput.text! )
    }
    
    
    func InputFreeze(){
        UsernameInput.isUserInteractionEnabled = false
        EmailInput.isUserInteractionEnabled = false
        PasswordInput.isUserInteractionEnabled = false
        
        UsernameInput.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.3)
        EmailInput.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.3)
        PasswordInput.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.3)
    }
    
    func InputUnFreeze(){
        UsernameInput.isUserInteractionEnabled = true
        EmailInput.isUserInteractionEnabled = true
        PasswordInput.isUserInteractionEnabled = true
        
        UsernameInput.textColor = APPCOLOR.ContentColor
        EmailInput.textColor = APPCOLOR.ContentColor
        PasswordInput.textColor = APPCOLOR.ContentColor
    }
}

@available(iOS 18.4, *)
class EMAIL_VERIFICATION_CNT: UIView , UITextFieldDelegate, UITextViewDelegate{
    let OTPfilds:[OTP_inputBox] = (0..<4).map {_ in OTP_inputBox()}
    let OTPStack = UIStackView()
    let VARIFICATIONBTN_LYT =  VARIFICATION_BTN_LYT()
    private var time: Timer?
    private var TotalSeconds:Int = 0
    
    var onVarifingTapped: ((String , UILabel) async -> Int)?
    var onResetTapped: (() -> Int)?
     
    // for how many second you wont to run the resend
    private let ResetButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Resend OTP", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .bold)
        button.setTitleColor(UIColor(red: 0.10, green: 0.46, blue: 0.98, alpha: 1), for: .normal) // blue
        return button
    }()
    
    private let VarifingButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Verifying", for: .normal)
        button.backgroundColor = .systemBlue
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .bold)
        button.layer.cornerRadius = 25
        button.setTitleColor(.white, for: .normal)
        return button
    }()
    
    private let messageLabel: UILabel = {
        let label = UILabel()
        label.text = "Resend code in "
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = UIColor(red: 0.29, green: 0.33, blue: 0.40, alpha: 1) // slate gray
        label.setContentHuggingPriority(.required, for: .horizontal)
        return label
    }()

    private lazy var TimerStackview: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [messageLabel, ResetButton])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.distribution = .equalSpacing
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
   
    

    override init(frame: CGRect) {
        super.init(frame: frame)
        Configur()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    var CombineOTP: String {
        OTPfilds.compactMap{ $0.text }.joined()
    }
    
    func Configur(){
        translatesAutoresizingMaskIntoConstraints = false
        OTPStackConfigur()
        TIMEconfiguration()
    }
    
    func TimeStart(GrantedSecond:Int){
        TotalSeconds = GrantedSecond
        time = Timer.scheduledTimer( withTimeInterval: 1.0, repeats: true ) { [weak self] timer in
            
            if(self!.TotalSeconds > 0){
                self!.TotalSeconds -= 1
                let minutes = self!.TotalSeconds / 60
                let seconds = self!.TotalSeconds % 60

                self!.messageLabel.text = String(
                    format: "Resend OTP in %02d:%02d",
                    minutes,
                    seconds
                )
                
                // Element configuration
                self!.messageLabel.textColor = APPCOLOR.ContentColor
                self!.ResetButton.setTitleColor(APPCOLOR.SubContentColor.withAlphaComponent(0.5), for: .normal)
                self!.ResetButton.addAction(  UIAction { _ in  }, for: .touchUpInside )
                
                
                
            }else{
                timer.invalidate()

                // Element configuration
                self!.messageLabel.textColor = APPCOLOR.SubContentColor.withAlphaComponent(0.5)
                self!.messageLabel.text = String(format: "Now Resend ")
                self!.ResetButton.setTitleColor(UIColor(red: 0.10, green: 0.46, blue: 0.98, alpha: 1), for: .normal)
            }
        }
    }
    
    func TimerStop(){
        time?.invalidate()
    }
    
    
    
    func OTPStackConfigur(){
        addSubview(OTPStack)
        OTPStack.translatesAutoresizingMaskIntoConstraints = false
        OTPStack.alignment = .center
        OTPStack.axis = .horizontal
        OTPStack.spacing = 12
        OTPStack.distribution = .fillEqually
        
        NSLayoutConstraint.activate([
                    OTPStack.topAnchor.constraint(equalTo: topAnchor , constant: 30),
                    OTPStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
                    OTPStack.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -10),
                    OTPStack.heightAnchor.constraint(equalToConstant: 60)
        ])
    
                                    
        for (index , OTPfild) in OTPfilds.enumerated() {

            OTPfild.delegate = self
            OTPfild.tag = index
                    
            OTPfild.translatesAutoresizingMaskIntoConstraints = false
            OTPfild.keyboardType = .numberPad
            OTPfild.textAlignment = .center
            
            OTPfild.backgroundColor = APPCOLOR.LayoutToperColor
            OTPfild.font = .systemFont(ofSize: 24, weight: .bold)
            OTPfild.textColor = APPCOLOR.ContentColor
            OTPfild.textContainerInset = UIEdgeInsets(
                top: 16,
                left: 0,
                bottom: 10,
                right: 0
            )
            
            OTPfild.layer.cornerRadius = 12
            OTPfild.layer.borderWidth = 1
            OTPfild.layer.borderColor = APPCOLOR.ContentColor.withAlphaComponent(0.3).cgColor
            OTPfild.clipsToBounds = true
            
            OTPfild.autocorrectionType = .no
            OTPfild.spellCheckingType = .no
            
            
            OTPStack.addArrangedSubview(OTPfild)
            NSLayoutConstraint.activate([
                OTPfild.topAnchor.constraint(equalTo: OTPStack.topAnchor),
                OTPfild.bottomAnchor.constraint(equalTo: OTPStack.bottomAnchor),
            ])
            
            OTPfild.onPast = { [weak self] pastedText in
                self!.HandlePaste(pastedText: pastedText)
            }
        }
        
    }
    
    private func TIMEconfiguration() {
        addSubview(TimerStackview)
        addSubview(VARIFICATIONBTN_LYT)
        VARIFICATIONBTN_LYT.addSubview(VarifingButton)
        VarifingButton.translatesAutoresizingMaskIntoConstraints = false
        TimerStackview.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([

            TimerStackview.topAnchor.constraint(equalTo: OTPStack.bottomAnchor),
            TimerStackview.leadingAnchor.constraint(equalTo: leadingAnchor),
            TimerStackview.trailingAnchor.constraint(equalTo: trailingAnchor),
            TimerStackview.heightAnchor.constraint(equalToConstant: 50),

            VARIFICATIONBTN_LYT.topAnchor.constraint(
                equalTo: TimerStackview.bottomAnchor,
                constant: 10
            ),
            VARIFICATIONBTN_LYT.leadingAnchor.constraint(equalTo: leadingAnchor),
            VARIFICATIONBTN_LYT.trailingAnchor.constraint(equalTo: trailingAnchor),
            VARIFICATIONBTN_LYT.heightAnchor.constraint(equalToConstant: 50),

            VarifingButton.topAnchor.constraint(equalTo: VARIFICATIONBTN_LYT.topAnchor),
            VarifingButton.leadingAnchor.constraint(equalTo: VARIFICATIONBTN_LYT.leadingAnchor, constant: 50),
            VarifingButton.trailingAnchor.constraint(equalTo: VARIFICATIONBTN_LYT.trailingAnchor, constant: -50),
            VarifingButton.bottomAnchor.constraint(equalTo: VARIFICATIONBTN_LYT.bottomAnchor),

            // ADD THIS
            VARIFICATIONBTN_LYT.bottomAnchor.constraint(
                equalTo: bottomAnchor,
                constant: -10
            )
        ])
        
        
        ResetButton.addTarget(self, action: #selector(HandelResetTapped), for: .touchUpInside)
        VarifingButton.addTarget(self, action: #selector(HandelVarifingTapped), for: .touchUpInside)
    }
    
    
    
    
    func textView( _ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String ) -> Bool {
        
        let currentText = textView.text ?? ""
        let newLength = currentText.count + text.count - range.length
        
        return newLength <= 1
    }
    
     func textViewDidChange(_ textView: UITextView) {
        // when this one is run make sure that move +1 current position to next position
        // recode the current position
        
        
        let fild = textView as? OTP_inputBox
        let index = fild?.tag
         
         if let text = textView.text, !text.isEmpty {
             if (index! < 3){
                 _ = OTPfilds[index! + 1].becomeFirstResponder()
             }else{
                 _ = OTPfilds[3].becomeFirstResponder()
             }
         }
         
         fild!.onAction = { [weak self] isAct in
             guard let self = self else { return }
             if isAct {
                 if(index! > 0){
                     _ = OTPfilds[index! - 1].becomeFirstResponder()
                 }else{
                     print("Run backword")
                     _ = OTPfilds[0].becomeFirstResponder()
                 }
             }
         }
    }
    
    func HandlePaste(pastedText:String){
        for (index , OTPfild) in OTPfilds.enumerated() {
            let digits = String(pastedText[pastedText.index(pastedText.startIndex, offsetBy: index)])
            OTPfild.text = digits
        }
    }
    
    // when varification success full torn off the resend button and make still this success button
    
    func HendelReset(){
        OTPfilds.forEach{$0.text = ""}
    }
    func TotalRemaningTime()->Int{
        return TotalSeconds
    }
    
    func HendelStart(TotalGivenSeconds:Int){
        if(TotalSeconds <= 0){
            self.TotalSeconds = TotalGivenSeconds
            TimeStart(GrantedSecond:TotalSeconds)
        }
    }
    
 
    
    

    @objc private func HandelResetTapped() {
        let TotalTime = onResetTapped?() ?? 300
        TotalSeconds = TotalTime
        
        TimeStart(GrantedSecond:TotalSeconds)
    }
    
    @objc private func HandelVarifingTapped()   {

        UIButton.animate(
               withDuration: 0.2,
               animations: {
                   self.VarifingButton.transform =
                       CGAffineTransform(scaleX: 0.90, y: 0.85)
               }
           ) { _ in
               UIButton.animate(withDuration: 0.35) {
                   self.VarifingButton.transform = .identity
               }
        }
        
        Task{
            guard let Result = await onVarifingTapped?(CombineOTP, messageLabel) else {
                return
            }
            if(Result == 400){
                messageLabel.textColor = .systemYellow
                messageLabel.text = "Plase Enter OTP"
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                }
            }else if(Result == 420){
                messageLabel.textColor = .systemRed
                messageLabel.text = "Enter 4 number of OTP"
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                }
            }else if(Result == 230){ // worng otp
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                }
                messageLabel.textColor = .systemYellow
                messageLabel.text = "please enter the correct OTP"
                
            }else if(Result == 220){ // otp expi
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                }
                messageLabel.textColor = .systemYellow
                messageLabel.text = "OTP Expired"
                
            }else if(Result == 200){
                messageLabel.textColor = .systemGreen
                messageLabel.text = "Verification successful"
                TimerStop()
                ResetButton.setTitleColor(APPCOLOR.SubContentColor.withAlphaComponent(0.5), for: .normal)
                ResetButton.addAction(  UIAction { _ in  }, for: .touchUpInside )
                
            }else if(Result == 201){
                messageLabel.textColor = .systemGreen
                messageLabel.text = "User register successful"
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                }
            }else if (Result == 500){
                messageLabel.textColor = .systemYellow
                messageLabel.text = "User not created Please Try again"
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                }
            }else if(Result == 405){
                messageLabel.textColor = .systemYellow
                messageLabel.text = "Must to provide image or image path"
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                } 
            }else if(Result == 409){
                messageLabel.textColor = .systemYellow
                messageLabel.text = "User Already Registered"
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                } 
            }else if(Result == 429){
                messageLabel.textColor = .systemRed
                messageLabel.text = "No more action allowed try again later"
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                } 
            }else if(Result == 400){
                messageLabel.textColor = .systemRed
                messageLabel.text = "Something went wrong try again later"
                TimerStop()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [self] in
                    TimeStart(GrantedSecond: TotalSeconds - 3)
                } 
            }
        }
        
        
        
        
        
        
    }
    
    
    
    

}


@available(iOS 18.4, *)
class OTP_inputBox: UITextView , UITextViewDelegate{
       var onPast:( (String)->Void )?
       var onAction: ( (Bool)->Void )?
       var onStopAction: ((Bool)->Void)?
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        print("User touched the OTP box")
        onStopAction?(true)
        super.touchesBegan(touches, with: event)
    }
    


    @objc func UserSingleTap() {
        print("User single tapped the OTP box")
    }

        override func paste(_ sender: Any?) {
            if let past = UIPasteboard.general.string{
                print(past)
                onPast?(past)
            }else{
                super.paste(sender)
            }
            
            return
        }
    
        override func deleteBackward() {
                onAction?(true)
                super.deleteBackward()
        }
        
        
        override func becomeFirstResponder() -> Bool {
            let react = super.becomeFirstResponder()
            if (react){
                layer.cornerRadius = 16
                layer.borderColor = APPCOLOR.ContentColor.cgColor
            }
            return react
        }
        
        override func resignFirstResponder() -> Bool {
            let react = super.resignFirstResponder()

            if (react) {
                layer.cornerRadius = 12
                layer.borderColor = APPCOLOR.ContentColor.withAlphaComponent(0.3).cgColor

            }

            return react
        }

    
        
}




class SINGIN_DIVIDER_CNT: UIView {

    // MARK: - Public
    var title: String = "OR SIGN UP WITH" {
        didSet { label.text = title }
    }

//    // MARK: - Subviews
    private let leftLine = UIView()
    private let rightLine = UIView()

    private let label: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 13, weight: .medium)
        l.textColor = UIColor(red: 0.45, green: 0.45, blue: 0.58, alpha: 1)
        l.textAlignment = .center
        l.setContentHuggingPriority(.required, for: .horizontal)
        l.setContentCompressionResistancePriority(.required, for: .horizontal)
        return l
    }()

    private let stack: UIStackView = {
        let s = UIStackView()
        s.axis = .horizontal
        s.alignment = .center
        s.distribution = .fill
        s.spacing = 12
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    // MARK: - Setup
    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false
        // backgroundColor = .blue
        addSubview(stack)
        
        label.text = title
        label.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.3)

        let lineColor = APPCOLOR.ContentColor.withAlphaComponent(0.3)
        [leftLine, rightLine].forEach {
            $0.backgroundColor = lineColor
            $0.heightAnchor.constraint(equalToConstant: 1).isActive = true
        }

        stack.addArrangedSubview(leftLine)
        stack.addArrangedSubview(label)
        stack.addArrangedSubview(rightLine)
        

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor ),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            leftLine.widthAnchor.constraint(equalTo: rightLine.widthAnchor)
        ])
        
    }
}

class SINGIN_OUSIDE_CNT: UIView {

    // MARK: - Types
    enum Provider: Int, CaseIterable {
        case google, apple, instagram
    }

    // MARK: - Public
    /// Called when an icon is tapped
    var onTap: ((Provider) -> Void)?

    // MARK: - Subviews
    private let stack: UIStackView = {
        let s = UIStackView()
        s.axis = .horizontal
        s.alignment = .center
        s.distribution = .equalSpacing
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    // MARK: - Setup
    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor),
            stack.centerXAnchor.constraint(equalTo: centerXAnchor),
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor),
            // Controls the gap look: a fixed width spreads the icons evenly
            stack.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.7)
        ])

        Provider.allCases.forEach { provider in
            stack.addArrangedSubview(makeButton(for: provider))
        }
    }

    private func makeButton(for provider: Provider) -> UIButton {
        let button = UIButton(type: .system)
        button.tag = provider.rawValue
        button.setImage(image(for: provider), for: .normal)
        button.imageView?.contentMode = .scaleAspectFit
        button.tintColor = (provider == .apple) ? .systemGray : nil
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 44).isActive = true
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true
        button.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
        return button
    }

    private func image(for provider: Provider) -> UIImage? {
        switch provider {
        case .google:
            return UIImage(systemName: "playstation.logo")
        case .apple:
            return UIImage(systemName: "apple.logo")
        case .instagram:
            return UIImage(systemName: "xbox.logo")
        }
    }

    // MARK: - Actions
    @objc private func buttonTapped(_ sender: UIButton) {
        guard let provider = Provider(rawValue: sender.tag) else { return }
        onTap?(provider)
    }
}

class SINGIN_ALTERNATIVE_CNT: UIView {

    // Called when "Log in" is tapped
    var onLoginTapped: (() -> Void)?

    private let messageLabel: UILabel = {
        let label = UILabel()
        label.text = "Already have an account?"
        label.font = .systemFont(ofSize: 17, weight: .regular)
        label.textColor = UIColor(red: 0.29, green: 0.33, blue: 0.40, alpha: 1) // slate gray
        label.setContentHuggingPriority(.required, for: .horizontal)
        return label
    }()

    private let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Log in", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .bold)
        button.setTitleColor(UIColor(red: 0.10, green: 0.46, blue: 0.98, alpha: 1), for: .normal) // blue
        return button
    }()

    private lazy var stackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [messageLabel, loginButton])
        stack.axis = .horizontal
        stack.spacing = 6
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            stackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            stackView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor),
            stackView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor)
        ])

        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
    }
    @objc private func loginTapped() {
        onLoginTapped?()
    }
}


class SINGINPOPUP_CNT:UIView{
    let Popup_Title = UILabel()
    let Popup_Description = UILabel()
//    let Popup_Username = UILabel()
//    let Popup_UserEmail = UILabel()
    private var Popup_SelectedUsers: [UIView] = []
    var onUserselected:((_ Mailid:String , _ Userid:UUID)->Void)?
    var onIgnore:(()->Void)?
    var Users: [OWNER_MODEL]
    
   //  var Popup_UserIgnoreBTN = UIButton(type: .system)
    // let Popup_usercontinueBTN = UIButton()
    let Popup_userLYT = SINGUP_POPUP_USERCONTENT_LYT()
    
    private func PopupTAG() -> UIView {

        let TitleWithDescription = UIView()
//        TitleWithDescription.backgroundColor = .systemYellow
        TitleWithDescription.translatesAutoresizingMaskIntoConstraints = false

        // MARK: - Title

        Popup_Title.text = "Existing Accounts"
        Popup_Title.textColor = APPCOLOR.ContentColor
        Popup_Title.textAlignment = .left
        Popup_Title.font = .systemFont(ofSize: 20, weight: .bold)
        Popup_Title.translatesAutoresizingMaskIntoConstraints = false

        // MARK: - Description

        Popup_Description.text = "Select an any of the existing account to log in, or press Ignore Button."
        Popup_Description.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.6)
        Popup_Description.textAlignment = .left
        Popup_Description.numberOfLines = 2
        Popup_Description.font = .systemFont(ofSize: 11, weight: .regular)
        Popup_Description.translatesAutoresizingMaskIntoConstraints = false

        // MARK: - Add Subviews

        TitleWithDescription.addSubview(Popup_Title)
        TitleWithDescription.addSubview(Popup_Description)

        // MARK: - Constraints

        NSLayoutConstraint.activate([

            Popup_Title.topAnchor.constraint(equalTo: TitleWithDescription.topAnchor),
            Popup_Title.leadingAnchor.constraint(equalTo: TitleWithDescription.leadingAnchor),
            Popup_Title.trailingAnchor.constraint(equalTo: TitleWithDescription.trailingAnchor),

            Popup_Description.topAnchor.constraint( equalTo: Popup_Title.bottomAnchor, constant: 5),
            Popup_Description.leadingAnchor.constraint(equalTo: TitleWithDescription.leadingAnchor),
            Popup_Description.trailingAnchor.constraint(equalTo: TitleWithDescription.trailingAnchor),
            Popup_Description.bottomAnchor.constraint(equalTo: TitleWithDescription.bottomAnchor)

        ])

        return TitleWithDescription
    }
    
    private func PopupUser(_ Username:String , UserEmail:String , Userid:String , Avtar:String ) -> UIView {
        let user = UIView()
        user.translatesAutoresizingMaskIntoConstraints = false
        user.backgroundColor = APPCOLOR.BackgroundColor.withAlphaComponent(0.2)
        user.layer.cornerRadius = 20
        user.heightAnchor.constraint(equalToConstant: 60).isActive = true
                
        let userid = UILabel()
        userid.text = "\(Userid)"

        let EmailLabel = UILabel()
         EmailLabel.translatesAutoresizingMaskIntoConstraints = false
         EmailLabel.text = "@ \(UserEmail)"
         EmailLabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.6)
         EmailLabel.font = .systemFont(ofSize: 12, weight: .regular)
        
        
        let UsernameLabel = UILabel()
        UsernameLabel.translatesAutoresizingMaskIntoConstraints = false
        UsernameLabel.text = Username
        UsernameLabel.textColor = APPCOLOR.ContentColor
        UsernameLabel.font = .systemFont(ofSize: 15, weight: .bold)
        
        
        let profileimgImage = UIImageView()
        profileimgImage.translatesAutoresizingMaskIntoConstraints = false
        profileimgImage.contentMode = .scaleAspectFill
        profileimgImage.clipsToBounds = true
        profileimgImage.layer.cornerRadius = 22
        profileimgImage.backgroundColor = APPCOLOR.SubContentColor
        
        
        
        Task{
            let imgname = await FileDownlode().ImgDonwlode(URL: Avtar , SaveType:.Temporary)
            await MainActor.run {
                profileimgImage.image = FileDownlode().FileDitacter(path: imgname , FileAt: .Temporary)
            }
        }
        user.addSubview(profileimgImage)
        user.addSubview(EmailLabel)
        user.addSubview(UsernameLabel)
        user.addSubview(userid)
        
        NSLayoutConstraint.activate([

                profileimgImage.leadingAnchor.constraint(equalTo: user.leadingAnchor, constant: 12),
                profileimgImage.centerYAnchor.constraint(equalTo: user.centerYAnchor),
                profileimgImage.widthAnchor.constraint(equalToConstant: 44),
                profileimgImage.heightAnchor.constraint(equalToConstant: 44),
                
                UsernameLabel.topAnchor.constraint(equalTo: user.topAnchor, constant: 10),
                UsernameLabel.leadingAnchor.constraint(equalTo: profileimgImage.trailingAnchor , constant: 10),
                
                
                EmailLabel.topAnchor.constraint(equalTo: UsernameLabel.bottomAnchor, constant: 5),
                EmailLabel.leadingAnchor.constraint(equalTo: profileimgImage.trailingAnchor, constant: 10)
        ])
        
        let tap = UITapGestureRecognizer(
            target: self,
            action: #selector(HandelUserselected(_:))
        )

        user.addGestureRecognizer(tap)
        user.isUserInteractionEnabled = true
        return user
    }
    
    private let Popup_UserIgnoreBTN: UIButton = {
        let IgnoreBTN = UIButton(type: .system)
        IgnoreBTN.backgroundColor = APPCOLOR.SubContentColor.withAlphaComponent(0.1)
        IgnoreBTN.setTitle("Ignore", for: .normal)
        IgnoreBTN.titleLabel?.font = .systemFont(ofSize: 17, weight: .bold)
        IgnoreBTN.setTitleColor(APPCOLOR.ContentColor, for: .normal)
        IgnoreBTN.layer.cornerRadius = 25
        return IgnoreBTN
    }()
    
    private let Popup_usercontinueBTN: UIButton = {
        let ContinueBTN = UIButton(type: .system)
        ContinueBTN.backgroundColor = APPCOLOR.SubContentColor.withAlphaComponent(0.7)
        ContinueBTN.setTitle("Continue", for: .normal)
        ContinueBTN.titleLabel?.font = .systemFont(ofSize: 17, weight: .bold)
        ContinueBTN.setTitleColor(.white, for: .normal)
        ContinueBTN.layer.cornerRadius = 25
        return ContinueBTN
    }()
    private let EmptyScreens:UILabel = {
        let ShowTheEmptyScreens = UILabel()
         ShowTheEmptyScreens.translatesAutoresizingMaskIntoConstraints = false
         ShowTheEmptyScreens.textColor = APPCOLOR.SubContentColor.withAlphaComponent(0.3)
         ShowTheEmptyScreens.font = .systemFont(ofSize: 20, weight: .bold)
         ShowTheEmptyScreens.textAlignment = .center
        return ShowTheEmptyScreens
    }()
    
    
    
    
    init(uaers: [ OWNER_MODEL]) {
        Users = uaers
        super.init(frame: .zero)
        Configur()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func Configur(){
        translatesAutoresizingMaskIntoConstraints = false
        let PopTitle = PopupTAG()
        addSubview(PopTitle)

        let UserScroll = UIScrollView()
        UserScroll.translatesAutoresizingMaskIntoConstraints = false
        UserScroll.showsVerticalScrollIndicator = true
        UserScroll.alwaysBounceVertical = true
//        UserScroll.backgroundColor = .darkSubContentColorAPPCOLOR

        let UserStack = UIStackView()
        UserStack.axis = .vertical
        UserStack.alignment = .fill
        UserStack.distribution = .fill
        UserStack.spacing = 5
        // UserStack.backgroundColor = .white
        UserStack.translatesAutoresizingMaskIntoConstraints = false
        
        
        // MARK: - BTN
        let BTNstack = UIStackView()
        BTNstack.axis = .horizontal
        BTNstack.alignment = .fill
        BTNstack.distribution = .fillEqually
        BTNstack.spacing = 15 // Gap between buttons
        BTNstack.isLayoutMarginsRelativeArrangement = true

        BTNstack.translatesAutoresizingMaskIntoConstraints = false
        BTNstack.addArrangedSubview(Popup_UserIgnoreBTN)
        BTNstack.addArrangedSubview(Popup_usercontinueBTN)
        
        addSubview(UserScroll)
        addSubview(EmptyScreens)
        addSubview(BTNstack)

        
        if(Users.isEmpty == true){
            EmptyScreens.text = "No account found"
        }else{
            UserScroll.addSubview(UserStack)
            NSLayoutConstraint.activate([
                UserStack.topAnchor.constraint(equalTo: UserScroll.contentLayoutGuide.topAnchor),
                UserStack.bottomAnchor.constraint(equalTo: UserScroll.contentLayoutGuide.bottomAnchor),
                UserStack.leadingAnchor.constraint(equalTo: UserScroll.contentLayoutGuide.leadingAnchor),
                UserStack.trailingAnchor.constraint(equalTo: UserScroll.contentLayoutGuide.trailingAnchor),
                UserStack.widthAnchor.constraint(equalTo: UserScroll.frameLayoutGuide.widthAnchor),
            ])
            for user in Users {
                let subview = PopupUser(user.username, UserEmail: user.email, Userid: user.id, Avtar: user.profileimg)
                UserStack.addArrangedSubview(subview)
            }
        }
        
        
        // MARK: - Constraints
        NSLayoutConstraint.activate([
            PopTitle.topAnchor.constraint(equalTo: topAnchor),
            PopTitle.leadingAnchor.constraint(equalTo: leadingAnchor),
            PopTitle.trailingAnchor.constraint(equalTo: trailingAnchor),
            PopTitle.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.2),
            
            UserScroll.topAnchor.constraint( equalTo: PopTitle.bottomAnchor,constant: 10),
            UserScroll.leadingAnchor.constraint(equalTo: leadingAnchor),
            UserScroll.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            BTNstack.topAnchor.constraint(equalTo: UserScroll.bottomAnchor, constant: 10),
            BTNstack.leadingAnchor.constraint(equalTo: leadingAnchor),
            BTNstack.trailingAnchor.constraint(equalTo: trailingAnchor),
            BTNstack.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.2),
            BTNstack.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            EmptyScreens.topAnchor.constraint(equalTo: PopTitle.bottomAnchor),
            EmptyScreens.leadingAnchor.constraint(equalTo: leadingAnchor),
            EmptyScreens.trailingAnchor.constraint(equalTo: trailingAnchor),
            EmptyScreens.bottomAnchor.constraint(equalTo: BTNstack.topAnchor),
        ])
        
        
        Popup_UserIgnoreBTN.addTarget(self, action: #selector(HandelUserIgnore), for: .touchUpInside)
        Popup_usercontinueBTN.addTarget(self, action: #selector(HandelUserContinue), for: .touchUpInside)

    }
    var Emailid:String?
    var ID:UUID?

    @objc private func HandelUserselected(_ sender: UITapGestureRecognizer) {
        guard let selectedUser = sender.view else { return }
        Popup_SelectedUsers.forEach {
            $0.backgroundColor = APPCOLOR.BackgroundColor.withAlphaComponent(0.2)
            $0.layer.cornerRadius = 20
        }
        Popup_SelectedUsers.removeAll()
        Popup_SelectedUsers.append(selectedUser)
        selectedUser.backgroundColor = APPCOLOR.BackgroundColor
        selectedUser.layer.cornerRadius = 30
        Popup_usercontinueBTN.backgroundColor = .systemBlue
    }
    
    @objc private func HandelUserContinue(){
        UIButton.animate(
               withDuration: 0.2,
               animations: {
                   self.Popup_usercontinueBTN.transform =
                       CGAffineTransform(scaleX: 0.90, y: 0.85)
               }
           ) { _ in
               UIButton.animate(withDuration: 0.35) {
                   self.Popup_usercontinueBTN.transform = .identity
               }
        }
        if(Popup_SelectedUsers.isEmpty == true){
            Emailid = ""
        }
        Popup_SelectedUsers.forEach { user in
            let email = user.subviews[1] as? UILabel
            let userid = user.subviews[3] as? UILabel
            Emailid = email!.text?.replacingOccurrences(of: "@ ", with: "", range: email!.text?.range(of: "@ ")) ?? ""
            ID = UUID(uuidString: (userid?.text)!)
        }
        onUserselected!(Emailid ?? "", ID! )
    }
    
    @objc private func HandelUserIgnore(){
        UIButton.animate(
               withDuration: 0.2,
               animations: {
                   self.Popup_UserIgnoreBTN.transform =
                       CGAffineTransform(scaleX: 0.90, y: 0.85)
               }
           ) { _ in
               UIButton.animate(withDuration: 0.35) {
                   self.Popup_UserIgnoreBTN.transform = .identity
               }
        }
        onIgnore!()
    }
}
