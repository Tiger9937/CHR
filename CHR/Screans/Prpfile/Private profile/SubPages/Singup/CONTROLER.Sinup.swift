import UIKit

struct Singin_CMPTS {
     let HEADER__CMPT = SINGIN_TITLE_CNT(title: "Singup")
}

struct Singin_LYTS {
    let HEADER_LYT             = SINGUP_HEADER_LYT()
    let GRUP_LYT           = SINGUP_GROUP_LYT()
    let OUTSIDE_LOG_LYT    = SINGUP_OUTSIDE_LOG_LYT()
    let DividerLYT         = SINGUP_DIVIDER_LYT()
    let ALTERNATIV_LYT     = SINGUP_ALTERNATIV_LYT()
    
    let SINGUPINPUTS_LYT   = SINGUP_INPUTS_LYT()
    // let POPUPLYT           = POPUP_LYT(ParentView: <#UIView#>)
    
}


@available(iOS 18.4, *)
@MainActor
class SINGIN_VC: UIViewController {
    
    let CMPT = Singin_CMPTS()
    let LYT = Singin_LYTS()
    let internetcall                = INTERNET()
    let refreshControl              = UIRefreshControl()
    
    override func viewDidLoad() {
        APPCOLOR.CurrentThem()
        
        view.backgroundColor = APPCOLOR.BackgroundColor
        view.addSubview(LYT.HEADER_LYT)
        
        Auto_Page_Sizing()
        HaderView()
        main()
    }
    
    func Auto_Page_Sizing() {
        LYT.HEADER_LYT.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            LYT.HEADER_LYT.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            LYT.HEADER_LYT.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            LYT.HEADER_LYT.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            LYT.HEADER_LYT.heightAnchor.constraint(equalToConstant: 60),
            
        ])
    }
    
    func HaderView() {
        let Haderlayout = LYT.HEADER_LYT
        let Haderview = CMPT.HEADER__CMPT
        Haderview.translatesAutoresizingMaskIntoConstraints = false
        Haderview.ButtonIshide(ishide: true)
        Haderlayout.addSubview(Haderview)
        
        NSLayoutConstraint.activate([
            Haderview.topAnchor.constraint(equalTo: Haderlayout.topAnchor, constant: 10),
            Haderview.leadingAnchor.constraint(equalTo: Haderlayout.leadingAnchor, constant: 10),
            Haderview.trailingAnchor.constraint(equalTo: Haderlayout.trailingAnchor, constant: -10),
            Haderview.heightAnchor.constraint(equalToConstant: 40),
        ])
    }
    
    
    func Online(Path:String) async throws-> OWNER_RES? {
        do {
            
            let data = try await internetcall.GET(
                URI: "\(ServerName.baseURL.rawValue)users/\(Path)"
            )
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(OWNER_RES.self, from: data)
            
        } catch let error {
            print(error)
            throw error
        }
    }
    
    func Online_POST(body:[String:Any]) async throws-> SINGUP_RES? {
        do {
            let data = try await internetcall.POST(
                URI: "\(ServerName.baseURL.rawValue)users/register",
                Body:body
            )
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(SINGUP_RES.self, from: data)
            
        } catch let error {
            throw error
        }
    }
    
    
    func main(){
        let GrupLYT = LYT.GRUP_LYT
        let AlternativLOG_LYT = LYT.ALTERNATIV_LYT
        let DividerLYT =  LYT.DividerLYT
        let OutsidelogLYT = LYT.OUTSIDE_LOG_LYT
        let InputLYT  = LYT.SINGUPINPUTS_LYT
        
        
        let SinginCNT = SINGIN_CNT()
        let DividerCNT = SINGIN_DIVIDER_CNT()
        let OutsideLogCNT = SINGIN_OUSIDE_CNT()
        let AlternativeCNT = SINGIN_ALTERNATIVE_CNT()
        let Verification_CNT = EMAIL_VERIFICATION_CNT()
        var Verification_CNTisactive = false
        
        func Email_Varification(Userid:UUID? , EmailInput:String , PasswordInput:String , UsernameInput:String ){
            
            
            let Haderview = CMPT.HEADER__CMPT
            Haderview.ButtonIshide(ishide: false)
            let VerificationCNT =  Verification_CNT
            
            SinginCNT.removeFromSuperview()
            InputLYT.addSubview(VerificationCNT)
            
            Haderview.onClickBackbutton = {
                
                Haderview.ButtonIshide(ishide: true)
                VerificationCNT.removeFromSuperview()
                InputLYT.addSubview(SinginCNT)
                
                if(VerificationCNT.TotalRemaningTime() >= 0){
                    Verification_CNTisactive = true
                }
                
                NSLayoutConstraint.activate([
                    InputLYT.topAnchor.constraint(equalTo: GrupLYT.topAnchor, constant: 20),
                    InputLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor , constant: 20),
                    InputLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor , constant: -20),
                    
                    SinginCNT.topAnchor.constraint(equalTo: InputLYT.topAnchor),
                    SinginCNT.leadingAnchor.constraint(equalTo: InputLYT.leadingAnchor),
                    SinginCNT.trailingAnchor.constraint(equalTo: InputLYT.trailingAnchor),
                    SinginCNT.bottomAnchor.constraint(equalTo: InputLYT.bottomAnchor),
                ])
            } 
            VerificationCNT.onVarifingTapped = { OTP, messageLabel  in
            
                messageLabel.text = "Loading..."
                messageLabel.textColor = .systemMint
                if(OTP == ""){
                    messageLabel.textColor = .systemYellow
                    messageLabel.text = "Plase Enter OTP"
                    return 400
                }else if(OTP.count != 4){
                    return 420
                }

                    do{
                        guard let IsvarificationSuccess = try await self.Online(Path: "EmailVarification?EmailOTP=\(OTP)") else {
                            return 0
                        }

                        if(IsvarificationSuccess.success){
                            do{
                                // Store User on device
                                var OwnerID = Userid
                                if (OwnerID == nil) {
                                    let Ownerid = UUID()
                                    let Owner_profileimg__coverimg = imageColocation.allCases.randomElement()?.rawValue
                                    
                                    _ = OWNER_Serv().CreatOwner(
                                        id: Ownerid,
                                        email: EmailInput,
                                        password: PasswordInput,
                                        username: UsernameInput,
                                        profileimg: Owner_profileimg__coverimg,
                                        coverimage: Owner_profileimg__coverimg
                                    )
                                    OwnerID = Ownerid
                                }
                                
                                let Owner = try OWNER_Serv().GetOwnerThoughtID(ID: OwnerID!)
                                
                                do{
                                    // Store User on Server
                                    let Singup = try await self.Online_POST(body: [
                                        "username":"\(Owner.username)",
                                        "email": "\(Owner.email)",
                                        "password": "\(Owner.password)",
                                        "fullname": "Hello world",
                                        "avtarURI":"\(Owner.profileimg)",
                                        "coverimageURI": "\(Owner.coverimage)"
                                    ])
                                    if(Singup?.statusCode == 200){
                                        return 201
                                    }
                                }catch let error as ErrorService_info{
                                    switch error.statusCode {
                                    case 329:
                                        return 405
                                    case 409:
                                        return 409
                                    case 405:
                                        return 405
                                    case 500:
                                        return 500
                                    default:
                                        return 200
                                    }
                                }
                            }catch{}
                        } 
                        
                    }catch let error as ErrorService_info{
                        switch error.statusCode {
                        case 450:
                            return 220
                        case 440:
                            return 230
                        default:
                            return 300
                        } 
                    }catch{}
                    return 200
            }
            
            NSLayoutConstraint.activate([
                VerificationCNT.topAnchor.constraint(equalTo: InputLYT.topAnchor , constant: -20),
                VerificationCNT.leadingAnchor.constraint(equalTo: InputLYT.leadingAnchor),
                VerificationCNT.trailingAnchor.constraint(equalTo: InputLYT.trailingAnchor),
                VerificationCNT.bottomAnchor.constraint(equalTo: InputLYT.bottomAnchor),
            ])
            
            if(VerificationCNT.TotalRemaningTime() <= 0){
                Verification_CNT.HendelStart(TotalGivenSeconds: 300)
                DispatchQueue.main.asyncAfter(deadline: .now() + 300) {
                    SinginCNT.InputUnFreeze()
                }
            }
        }
        
        view.addSubview(GrupLYT)
        view.addSubview(AlternativLOG_LYT)
        
        GrupLYT.addSubview(InputLYT)
        GrupLYT.addSubview(DividerLYT)
        GrupLYT.addSubview(OutsidelogLYT)
        
        InputLYT.addSubview(SinginCNT)
        DividerLYT.addSubview(DividerCNT)
        OutsidelogLYT.addSubview(OutsideLogCNT)
        AlternativLOG_LYT.addSubview(AlternativeCNT)
        
        SinginCNT.onClickSingup = { FildINFO_Display,EmailID,Password,Username in
            FildINFO_Display.text = "Loading..."
            FildINFO_Display.textColor = .systemMint
            
            Task{
                
                do{
                    let Owner = OWNER_Serv()
                    let OwnerResult = try Owner.GetOwner()
                    
                    if(Verification_CNT.TotalRemaningTime() <= 0){
                        Verification_CNTisactive = false
                    }
                    
                    if(Verification_CNTisactive){
                        FildINFO_Display.text = "OTP sending successful"
                        FildINFO_Display.textColor = .systemGreen
                        SinginCNT.InputFreeze()
                        Email_Varification(Userid: nil, EmailInput: EmailID, PasswordInput: Password, UsernameInput: Username)
                    }else{ 
                        let popUpCNT = SINGINPOPUP_CNT(uaers: OwnerResult)
                        let PopupLYT = POPUP_LYT(ParentView: self.view)
                        SinginCNT.InputFreeze()
                        PopupLYT.addSubview(popUpCNT) 
                        NSLayoutConstraint.activate([
                            popUpCNT.topAnchor.constraint(equalTo: PopupLYT.topAnchor , constant: 20),
                            popUpCNT.leadingAnchor.constraint(equalTo: PopupLYT.leadingAnchor , constant: 20),
                            popUpCNT.trailingAnchor.constraint(equalTo: PopupLYT.trailingAnchor , constant: -20),
                            popUpCNT.bottomAnchor.constraint(equalTo: PopupLYT.bottomAnchor, constant: -20)
                        ])
                        popUpCNT.onUserselected = {email,userid  in
                            Task{
                                PopupLYT.RemoveBlurEfect()
                                popUpCNT.removeFromSuperview()
                                PopupLYT.removeFromSuperview()
                                
                                FildINFO_Display.text = "Loading..."
                                FildINFO_Display.textColor = .systemMint
                                
                                do{
                                    var ststuscode = 0
                                    if(Verification_CNTisactive == false){
                                        guard let isSendDone = try await self.Online(Path: "OTPSendOnemail?userEmail=\(email)") else {
                                            FildINFO_Display.text = "OTP sending failed"
                                            FildINFO_Display.textColor = .systemRed
                                            return
                                        }
                                        ststuscode = isSendDone.statusCode
                                    }
                                    if (ststuscode == 200) {
                                        FildINFO_Display.text = "OTP sending successful"
                                        FildINFO_Display.textColor = .systemGreen
                                        Email_Varification(Userid: nil, 
                                                           EmailInput: email, PasswordInput: Password, 
                                                           UsernameInput: Username
                                        )
                                    }else if(Verification_CNTisactive){
                                        Email_Varification(Userid: nil, 
                                                           EmailInput: email, PasswordInput: Password, 
                                                           UsernameInput: Username
                                        )
                                    }
                                }catch let error as ErrorService_info{
                                    switch error.statusCode {
                                    case 325:
                                        FildINFO_Display.text = error.message
                                        FildINFO_Display.textColor = .systemYellow
                                    case 400:
                                        FildINFO_Display.text = error.message
                                        FildINFO_Display.textColor = .systemRed
                                    default:
                                        return
                                    }
                                }catch{}
                                
                            }
                        }
                        popUpCNT.onIgnore = {
                            Task{
                                do{
                                    PopupLYT.RemoveBlurEfect()
                                    popUpCNT.removeFromSuperview()
                                    PopupLYT.removeFromSuperview()
                                    
                                    FildINFO_Display.text = "Loading..."
                                    FildINFO_Display.textColor = .systemMint
                                    
                                    var ststuscode = 0
                                    if(Verification_CNTisactive == false){
                                        guard let isSendDone = try await self.Online(Path: "OTPSendOnemail?userEmail=\(EmailID)") else {
                                            FildINFO_Display.text = "OTP sending failed"
                                            FildINFO_Display.textColor = .systemRed
                                            return
                                        }
                                        ststuscode = isSendDone.statusCode
                                    }
                                    if (ststuscode == 200) {
                                        
                                        Email_Varification(Userid: nil, 
                                                           EmailInput: EmailID, PasswordInput: Password, 
                                                           UsernameInput: Username
                                        )
                                    }else if(Verification_CNTisactive){
                                        Email_Varification(Userid: nil, 
                                                           EmailInput: EmailID, PasswordInput: Password, 
                                                           UsernameInput: Username
                                        )
                                    }
                                }catch let error as ErrorService_info{ 
                                    
                                    switch error.statusCode {
                                    case 325:
                                        FildINFO_Display.text = error.message
                                        FildINFO_Display.textColor = .systemYellow
                                    case 400:
                                        FildINFO_Display.text = error.message
                                        FildINFO_Display.textColor = .systemRed
                                    default:
                                        FildINFO_Display.text = error.message
                                        FildINFO_Display.textColor = .systemRed
                                    } 
                                }catch{}
                                
                            }
                        }
                    }
                }catch{}
            }            
        }
        
        
        
        
        
        
        NSLayoutConstraint.activate([
            GrupLYT.topAnchor.constraint(
                equalTo: LYT.HEADER_LYT.bottomAnchor,
                constant: 20
            ),
            GrupLYT.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            GrupLYT.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            
            InputLYT.topAnchor.constraint(equalTo: GrupLYT.topAnchor, constant: 20),
            InputLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor , constant: 20),
            InputLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor , constant: -20),
            
            SinginCNT.topAnchor.constraint(equalTo: InputLYT.topAnchor),
            SinginCNT.leadingAnchor.constraint(equalTo: InputLYT.leadingAnchor),
            SinginCNT.trailingAnchor.constraint(equalTo: InputLYT.trailingAnchor),
            SinginCNT.bottomAnchor.constraint(equalTo: InputLYT.bottomAnchor),
            
            DividerLYT.topAnchor.constraint(equalTo: InputLYT.bottomAnchor, constant: 20),
            DividerLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 35),
            DividerLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -35),
            DividerLYT.heightAnchor.constraint(equalToConstant: 20),
            
            DividerCNT.topAnchor.constraint(equalTo: DividerLYT.topAnchor, ),
            DividerCNT.leadingAnchor.constraint(equalTo: DividerLYT.leadingAnchor),
            DividerCNT.trailingAnchor.constraint(equalTo: DividerLYT.trailingAnchor),
            DividerCNT.bottomAnchor.constraint(equalTo: DividerLYT.bottomAnchor),
            
            OutsidelogLYT.topAnchor.constraint(equalTo: DividerLYT.bottomAnchor , constant: 10),
            OutsidelogLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
            OutsidelogLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            OutsidelogLYT.bottomAnchor.constraint(equalTo: GrupLYT.bottomAnchor, constant: -10),
            OutsidelogLYT.heightAnchor.constraint(equalToConstant: 100),
            
            
            OutsideLogCNT.topAnchor.constraint(equalTo: OutsidelogLYT.topAnchor, constant: 10),
            OutsideLogCNT.leadingAnchor.constraint(equalTo: OutsidelogLYT.leadingAnchor, constant: 20),
            OutsideLogCNT.trailingAnchor.constraint(equalTo: OutsidelogLYT.trailingAnchor, constant: -20),
            OutsideLogCNT.bottomAnchor.constraint(equalTo: OutsidelogLYT.bottomAnchor, constant: -10),
            
            //  DividerCNT.bottomAnchor.constraint(equalTo: DividerLYT.bottomAnchor, constant: -10)
            
            AlternativLOG_LYT.topAnchor.constraint(equalTo:GrupLYT.bottomAnchor , constant: 10),
            AlternativLOG_LYT.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            AlternativLOG_LYT.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            AlternativLOG_LYT.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
            
            AlternativeCNT.topAnchor.constraint(equalTo:AlternativLOG_LYT.topAnchor),
            AlternativeCNT.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            AlternativeCNT.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
        ])
        
        
        
    }
}
