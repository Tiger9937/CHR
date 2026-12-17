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
        Haderlayout.addSubview(Haderview)
        
        NSLayoutConstraint.activate([
            Haderview.topAnchor.constraint(equalTo: Haderlayout.topAnchor, constant: 10),
            Haderview.leadingAnchor.constraint(equalTo: Haderlayout.leadingAnchor, constant: 10),
            Haderview.trailingAnchor.constraint(equalTo: Haderlayout.trailingAnchor, constant: -10),
            Haderview.heightAnchor.constraint(equalToConstant: 40),
        ])
    }
    
    
    func Online(Path:String) async -> OWNER_RES? {
        do {
            
                let data = try await internetcall.GET(
                    URI: "\(ServerName.baseURL.rawValue)users/\(Path)"
                )
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                
                return try decoder.decode(OWNER_RES.self, from: data)
        }
        catch {
            let (WentWorng, Retrybutton) = ERRORVIEW.WentWorng(
                ErrorTitle: "Somthing Went Worng",
                Descrption: "Anable to connect to the server. We couldn't connect to our server right now If the problem continues, please try again later."
            )
        }
        return nil
    }
    
    
    // http://localhost:8000/Api/v1/users/register
    
    
    func ONLINE(body:[String:Any]) async -> SINGUP_RES? {
        do {
            let data = try await internetcall.POST(
                URI: "\(ServerName.baseURL.rawValue)users/register",
                Body:body
            )

            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
                        
            return try decoder.decode(SINGUP_RES.self, from: data)

        } catch {

            let (WentWorng, Retrybutton) = ERRORVIEW.WentWorng(
                ErrorTitle: "Something Went Wrong",
                Descrption: "Unable to connect to the server. Please try again later."
            )

            return nil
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
        func Email_Varification(Userid:UUID){
            let VerificationCNT =  EMAIL_VERIFICATION_CNT(TotalSeconds: 300)
            SinginCNT.removeFromSuperview()
            InputLYT.addSubview(VerificationCNT)
            // cll the server and vartying the otp and het the result
            // if the result is successfull get the excat user from the coredata and get the other data like emal password etx..
            // then call login for and during login remove the password
            VerificationCNT.onVarifingTapped = { OTP, messageLabel  in
                if(OTP == ""){
                    messageLabel.textColor = .systemYellow
                    messageLabel.text = "Plase Enter OTP"
                   return 400
                }else if(OTP.count != 4){
                    messageLabel.textColor = .systemRed
                    messageLabel.text = "Enter 4 number of OTP"
                    return 420
                }
                
                
                    messageLabel.text = "Loading..."
                    messageLabel.textColor = .systemMint
                    
                    guard let isSendDone = await self.Online(Path: "EmailVarification?EmailOTP=\(OTP)") else {
                        return 400
                    }
                    
                    return await MainActor.run {
                        switch isSendDone.statusCode {
                                case 200:
                            Task{
                                do{
                                    let Owner = try OWNER_Serv().GetOwnerThoughtID(ID: Userid)
                                    let Singup = await self.ONLINE(body: [
                                        "username":"\(Owner.username)",
                                        "email": "\(Owner.email)",
                                        "password": "\(Owner.password)",
                                        "fullname": "Hello world",
                                        "avtarURI":"\(Owner.profileimg)",
                                        "coverimageURI": "\(Owner.coverimage)"
                                    ])
                                    
                                    print("User become success fuly register::",Singup)
                                }catch{}
                            }
                            return 200
                                case 350:
                                    
                                    return 230
                                case 340:
                                   
                                    return 220

                                default:
                                    
                                    return 420
                                }
                    }
            }
            NSLayoutConstraint.activate([
                VerificationCNT.topAnchor.constraint(equalTo: InputLYT.topAnchor , constant: -20),
                VerificationCNT.leadingAnchor.constraint(equalTo: InputLYT.leadingAnchor),
                VerificationCNT.trailingAnchor.constraint(equalTo: InputLYT.trailingAnchor),
                VerificationCNT.bottomAnchor.constraint(equalTo: InputLYT.bottomAnchor),
                InputLYT.heightAnchor.constraint( equalTo: GrupLYT.heightAnchor, multiplier: 0.54
                )
            ])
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

        
        
        SinginCNT.onClickSingup = { FildINFO_Display,EmailID,Ownerid   in
            let Owner = OWNER_Serv()
            do{
                let OwnerResult = try Owner.GetOwner()
                if(OwnerResult.isEmpty == true){
                    Task{
                        FildINFO_Display.text = "Loading..."
                        FildINFO_Display.textColor = .systemMint
                        
                        guard let isSendDone = await self.Online(Path: "OTPSendOnemail?userEmail=\(EmailID)") else {
                            FildINFO_Display.text = "OTP sending  failed"
                            FildINFO_Display.textColor = .systemRed
                            return
                        }
                        
                        await MainActor.run {
                                if isSendDone.success {
                                    FildINFO_Display.text = "OTP sending successful"
                                    FildINFO_Display.textColor = .systemGreen
                                    Email_Varification(Userid: Ownerid)
                                } else {
                                    FildINFO_Display.text = "OTP sending  failed"
                                    FildINFO_Display.textColor = .systemRed
                                }
                        }
                    }
                }
                
                let popUpCNT = SINGINPOPUP_CNT(uaers: OwnerResult)
                let PopupLYT = POPUP_LYT(ParentView: self.view)
                PopupLYT.addSubview(popUpCNT)
                NSLayoutConstraint.activate([
                    popUpCNT.topAnchor.constraint(equalTo: PopupLYT.topAnchor , constant: 20),
                    popUpCNT.leadingAnchor.constraint(equalTo: PopupLYT.leadingAnchor , constant: 20),
                    popUpCNT.trailingAnchor.constraint(equalTo: PopupLYT.trailingAnchor , constant: -20),
                    popUpCNT.bottomAnchor.constraint(equalTo: PopupLYT.bottomAnchor, constant: -20)
                ])
                popUpCNT.onUserselected = {email,userid  in
                    PopupLYT.RemoveBlurEfect()
                    popUpCNT.removeFromSuperview()
                    PopupLYT.removeFromSuperview()
                    Task{
                        FildINFO_Display.text = "Loading..."
                        FildINFO_Display.textColor = .systemMint
                        
                        guard let isSendDone = await self.Online(Path:"OTPSendOnemail?userEmail=\(EmailID)") else {
                            FildINFO_Display.text = "OTP sending  failed"
                            FildINFO_Display.textColor = .systemRed
                            print("program hear")
                            return
                        }
                        
                        await MainActor.run {
                                if isSendDone.success {
                                    FildINFO_Display.text = "OTP sending successful"
                                    FildINFO_Display.textColor = .systemGreen
                                    Email_Varification(Userid: UUID(uuidString: userid)!)
                                } else {
                                    FildINFO_Display.text = "OTP sending  failed"
                                    FildINFO_Display.textColor = .systemRed
                                }
                        }
                    }
                }
                popUpCNT.onIgnore = {
                    PopupLYT.RemoveBlurEfect()
                    popUpCNT.removeFromSuperview()
                    PopupLYT.removeFromSuperview()
                    Task{
                        FildINFO_Display.text = "Loading..."
                        FildINFO_Display.textColor = .systemMint
                        
                        guard let isSendDone = await self.Online(Path:"OTPSendOnemail?userEmail=\(EmailID)") else {
                            FildINFO_Display.text = "OTP sending  failed"
                            FildINFO_Display.textColor = .systemRed
                            return
                        }
                        
                        await MainActor.run {
                                if isSendDone.success {
                                    FildINFO_Display.text = "OTP sending successful"
                                    FildINFO_Display.textColor = .systemGreen
                                    Email_Varification(Userid: Ownerid)
                                } else {
                                    FildINFO_Display.text = "OTP sending  failed"
                                    FildINFO_Display.textColor = .systemRed
                                }
                        }
                    }

                }
            }catch{}
        }
        
        
        
        
        
//        VerificationCNT.onResetTapped = {
//            return 300
//        }
//        
//        VerificationCNT.onVarifingTapped = { Data in print(Data)

//        }
       
        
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
            
                DividerCNT.topAnchor.constraint(equalTo: DividerLYT.topAnchor, ),
                DividerCNT.leadingAnchor.constraint(equalTo: DividerLYT.leadingAnchor),
                DividerCNT.trailingAnchor.constraint(equalTo: DividerLYT.trailingAnchor),
                DividerCNT.bottomAnchor.constraint(equalTo: DividerLYT.bottomAnchor),
            
            OutsidelogLYT.topAnchor.constraint(equalTo: DividerLYT.bottomAnchor , constant: 10),
            OutsidelogLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
            OutsidelogLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            OutsidelogLYT.bottomAnchor.constraint(equalTo: GrupLYT.bottomAnchor, constant: -10),
            
           
            
            OutsideLogCNT.topAnchor.constraint(equalTo: OutsidelogLYT.topAnchor, constant: 10),
            OutsideLogCNT.leadingAnchor.constraint(equalTo: OutsidelogLYT.leadingAnchor, constant: 20),
            OutsideLogCNT.trailingAnchor.constraint(equalTo: OutsidelogLYT.trailingAnchor, constant: -20),
            OutsideLogCNT.bottomAnchor.constraint(equalTo: OutsidelogLYT.bottomAnchor, constant: -20),
            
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


