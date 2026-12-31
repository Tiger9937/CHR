import UIKit

struct ForgetPassword_CMPTS {
    let HEADER__CMPT = HEADER_CMPT(title: "Forget Password")
}

struct ForgetPassword_LYTS {
    let HEADER_LYT             = FORGATPASSWORD_HEADER_LYT()
    let GROUP_LYT = FORGATPASSWORD_GROUP_LYT()
    let USERFINDER_LYT = FORGATPASSWORD_USERFINDER_LYT()
    let EMAILVARIFICATION_LYT = FORGATPASSWORD_EMAILVARIFICATION_LYT()
    let POPUP_LYT = FORGATPASSWORD_POPUP_LYT()
    let DIVIDER_LYT = FORGATPASSWORD_DIVIDER_LYT()
    let INPUTS_LYT =  FORGATPASSWORD_INPUTS_LYT()
    let OTHER_LYT =  FORGATPASSWORD_OTHER_LYT()
}


@MainActor
class FORGETPASSWORD_VC: UIViewController {
    let CMPT = ForgetPassword_CMPTS()
    let LYT = ForgetPassword_LYTS()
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
    
    
    func Online_POST(body:[String:Any]) async throws -> FORGETPASSWORD_RES? {
        do {
            print(body)
            let data = try await internetcall.POST(
                URI: "\(ServerName.baseURL.rawValue)users/forgetpassword",
                Body:body
            )
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(FORGETPASSWORD_RES.self, from: data)
            
        } catch let error {
            throw error
        }
    }
    
    func main(){
        let GrupLYT  = LYT.GROUP_LYT
        let UserfinderLYT = LYT.USERFINDER_LYT
        let InputsLYT = LYT.INPUTS_LYT
        let EmailVarificationLYT = LYT.EMAILVARIFICATION_LYT
        let PopupLYT =  LYT.POPUP_LYT
        let DividerLYT  =  LYT.DIVIDER_LYT
        let OtherLYT = LYT.OTHER_LYT
        
        
        let ChooseAcountCNT = FORGETPASSWORD_CHOOSEACCOUNT_CNT()
        let DivideCNT = FORGETPASSWORD_DIVIDER_CNT(title: "OR via Email")
        let AfterChooseAcountinputsCNT = FORGETPASSWORD_AFTERCHOOSEACOUNT_INPUTS_CNT()
        let inputsCNT = FORGETPASSWORD_INPUTS_CNT()
        let OtherCNT  = FORGETPASSWORD_OTHER_CNT()
        
        view.addSubview(GrupLYT)
        view.addSubview(OtherLYT)
        
        GrupLYT.addSubview(UserfinderLYT)
        GrupLYT.addSubview(DividerLYT)
        GrupLYT.addSubview(InputsLYT)
        OtherLYT.addSubview(OtherCNT)

        
        UserfinderLYT.addSubview(ChooseAcountCNT)
        DividerLYT.addSubview(DivideCNT)
        InputsLYT.addSubview(inputsCNT)
        
        
        
        ChooseAcountCNT.onselfClick = {
            // remove the chous LYT
            // and add call the after chous function call
            let Owner = OWNER_Serv()
            do{
                let OwnerResult = try Owner.GetOwner()
                
                let popUpCNT = SINGINPOPUP_CNT(uaers: OwnerResult)
                let PopupLYT = POPUP_LYT(ParentView: self.view)
                PopupLYT.addSubview(popUpCNT)
                
                popUpCNT.onUserselected = {email,userid  in
                    PopupLYT.RemoveBlurEfect()
                    popUpCNT.removeFromSuperview()
                    PopupLYT.removeFromSuperview()
                    do{
                        let SelectedOwner = try Owner.GetOwnerThoughtID(ID: userid)
                        self.SelectedAcountView(
                            GrupLYT:GrupLYT, ChooseAcountCNT: ChooseAcountCNT,
                            UserfinderLYT: UserfinderLYT,
                                        DividerLYT:DividerLYT,
                                        DivideCNT:DivideCNT,
                                        inputsCNT:inputsCNT,
                                        InputsLYT:InputsLYT,
                                        AfterChooseAcountinputsCNT:AfterChooseAcountinputsCNT,
                                        userinfo: SelectedOwner.email, userinfo: SelectedOwner.username,
                                        userinfo: SelectedOwner.profileimg)
                        
                        DivideCNT.removeFromSuperview()
                        DividerLYT.removeFromSuperview()
                        inputsCNT.removeFromSuperview()
                        InputsLYT.addSubview(AfterChooseAcountinputsCNT)
                        
                        AfterChooseAcountinputsCNT.onRestClick = {Password,Conformedpassword,Informinglabel in 
                            Task{
                                do{
                                    let Result = try await self.Online_POST(body: [
                                          "email":"\(SelectedOwner.email)",
                                          "password":"\(Conformedpassword)"
                                    ])
                                    if (Result!.statusCode == 200){
                                        Informinglabel.textColor = .systemGreen
                                        Informinglabel.text = Result?.message
                                    }
                                }catch let error as ErrorService_info{
                                    switch error.statusCode {
                                        case 404:
                                            Informinglabel.textColor = .systemYellow
                                            Informinglabel.text = error.message
                                            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [] in
                                                Informinglabel.text = "If Remember password"
                                                Informinglabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
                                            }
                                        case 400:
                                            Informinglabel.textColor = .systemRed
                                            Informinglabel.text = error.message
                                            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [] in
                                                Informinglabel.text = "If Remember password"
                                                Informinglabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
                                            }
                                        case 500:
                                            Informinglabel.textColor = .systemRed
                                            Informinglabel.text = error.message
                                            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [] in
                                                Informinglabel.text = "If Remember password"
                                                Informinglabel.textColor = APPCOLOR.ContentColor.withAlphaComponent(0.5)
                                            }
                                    default:
                                        return
                                    }
                                }catch{}
                            }
                        }

                        NSLayoutConstraint.activate([
                            InputsLYT.topAnchor.constraint(
                                equalTo: UserfinderLYT.bottomAnchor
                            ),

                            AfterChooseAcountinputsCNT.topAnchor.constraint(
                                equalTo: InputsLYT.topAnchor
                            ),

                            AfterChooseAcountinputsCNT.leadingAnchor.constraint(
                                equalTo: InputsLYT.leadingAnchor,
                                constant: 10
                            ),

                            AfterChooseAcountinputsCNT.trailingAnchor.constraint(
                                equalTo: InputsLYT.trailingAnchor,
                                constant: -10
                            ),

                            AfterChooseAcountinputsCNT.bottomAnchor.constraint(
                                equalTo: InputsLYT.bottomAnchor
                            )
                        ])
                        self.view.layoutIfNeeded()
                        
                        
                    }catch{}
                }
                
                NSLayoutConstraint.activate([
                    popUpCNT.topAnchor.constraint(equalTo: PopupLYT.topAnchor , constant: 20),
                    popUpCNT.leadingAnchor.constraint(equalTo: PopupLYT.leadingAnchor , constant: 20),
                    popUpCNT.trailingAnchor.constraint(equalTo: PopupLYT.trailingAnchor , constant: -20),
                    popUpCNT.bottomAnchor.constraint(equalTo: PopupLYT.bottomAnchor, constant: -20),
                ])
                
                popUpCNT.onIgnore = {
                    PopupLYT.RemoveBlurEfect()
                    popUpCNT.removeFromSuperview()
                    PopupLYT.removeFromSuperview()
                }
            }catch{}
        }
        
        inputsCNT.onVarificationClick = {Emailid,Password,Conformedpassword,InformedLabel  in
            InformedLabel.textColor = .systemMint
            InformedLabel.text = "Loading..."
            Task{
                do{
                    let Result = try await self.Online_POST(body: [
                          "email":"\(Emailid)",
                          "password":"\(Conformedpassword)"
                    ])
                    if (Result!.statusCode == 200){
                        InformedLabel.textColor = .systemGreen
                        InformedLabel.text = Result?.message
                    }
                }catch let error as ErrorService_info{
                    switch error.statusCode {
                        case 404:
                            InformedLabel.textColor = .systemYellow
                            InformedLabel.text = error.message
                        case 400:
                            InformedLabel.textColor = .systemRed
                            InformedLabel.text = error.message
                        case 500:
                            InformedLabel.textColor = .systemRed
                            InformedLabel.text = error.message
                    default:
                        return
                    }
                }catch{}
            }
        }
        
        
        
        NSLayoutConstraint.activate([
            GrupLYT.topAnchor.constraint(equalTo: LYT.HEADER_LYT.bottomAnchor, constant: 20),
            GrupLYT.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            GrupLYT.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            
            
            UserfinderLYT.topAnchor.constraint(equalTo: GrupLYT.topAnchor, constant: 20),
            UserfinderLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor , constant: 10),
            UserfinderLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor , constant: -10),
            UserfinderLYT.heightAnchor.constraint(equalToConstant: 70),
            
                ChooseAcountCNT.topAnchor.constraint(equalTo: UserfinderLYT.topAnchor),
                ChooseAcountCNT.leadingAnchor.constraint(equalTo: UserfinderLYT.leadingAnchor, constant: 10),
                ChooseAcountCNT.trailingAnchor.constraint(equalTo: UserfinderLYT.trailingAnchor , constant: -10),
                ChooseAcountCNT.bottomAnchor.constraint(equalTo: UserfinderLYT.bottomAnchor ),
                
            DividerLYT.topAnchor.constraint(equalTo: UserfinderLYT.bottomAnchor , constant: 5),
            DividerLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor , constant: 10),
            DividerLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor , constant: -10),
            DividerLYT.heightAnchor.constraint(equalToConstant: 30),
            
                DivideCNT.topAnchor.constraint(equalTo: DividerLYT.topAnchor),
                DivideCNT.leadingAnchor.constraint(equalTo: DividerLYT.leadingAnchor , constant: 20),
                DivideCNT.trailingAnchor.constraint(equalTo: DividerLYT.trailingAnchor , constant: -20),
                DivideCNT.bottomAnchor.constraint(equalTo: DividerLYT.bottomAnchor),
                
            InputsLYT.topAnchor.constraint(equalTo: DividerLYT.bottomAnchor , constant: 5),
            InputsLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor , constant: 10),
            InputsLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor , constant: -10),
            InputsLYT.bottomAnchor.constraint(equalTo: GrupLYT.bottomAnchor , constant: -30),

            
                inputsCNT.topAnchor.constraint(equalTo: InputsLYT.topAnchor),
                inputsCNT.leadingAnchor.constraint(equalTo: InputsLYT.leadingAnchor , constant: 10),
                inputsCNT.trailingAnchor.constraint(equalTo: InputsLYT.trailingAnchor , constant: -10),
                inputsCNT.bottomAnchor.constraint(equalTo: InputsLYT.bottomAnchor),

            OtherLYT.topAnchor.constraint(equalTo: GrupLYT.bottomAnchor),
            OtherLYT.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            OtherLYT.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            OtherLYT.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
                OtherCNT.centerYAnchor.constraint(equalTo: OtherLYT.centerYAnchor),
                OtherCNT.leadingAnchor.constraint(equalTo: OtherLYT.leadingAnchor),
                OtherCNT.trailingAnchor.constraint(equalTo: OtherLYT.trailingAnchor),
        ])
        
    }
    
    private func SelectedAcountView(
        GrupLYT:UIView,
        ChooseAcountCNT: UIView,
        UserfinderLYT: UIView,
        DividerLYT:UIView,
        DivideCNT:UIView,
        inputsCNT:UIView,
        InputsLYT:UIView,
        AfterChooseAcountinputsCNT:UIView,
        userinfo Email: String, userinfo Username: String, userinfo Profileimg: String
    ){
        ChooseAcountCNT.removeFromSuperview()
        DividerLYT.removeFromSuperview()
            DivideCNT.removeFromSuperview()
        inputsCNT.removeFromSuperview()
        
        let AfterchooseCNT = FORGETPASSWORD_AFTERCHOOSEACOUNT_CNT(Email: Email, Username: Username,
            Profileimg: Profileimg
        )
        UserfinderLYT.addSubview(AfterchooseCNT)
        NSLayoutConstraint.activate([
            AfterchooseCNT.topAnchor.constraint(equalTo: UserfinderLYT.topAnchor),
            AfterchooseCNT.leadingAnchor.constraint(equalTo: UserfinderLYT.leadingAnchor, constant: 10),
            AfterchooseCNT.trailingAnchor.constraint(equalTo: UserfinderLYT.trailingAnchor , constant: -10),
            AfterchooseCNT.bottomAnchor.constraint(equalTo: UserfinderLYT.bottomAnchor ),
        ])
        
        AfterchooseCNT.onClickDelete = { [self] in
            AfterchooseCNT.removeFromSuperview()
            AfterChooseAcountinputsCNT.removeFromSuperview()
            UserfinderLYT.removeFromSuperview()
            
            GrupLYT.addSubview(UserfinderLYT)
            GrupLYT.addSubview(DividerLYT)
            GrupLYT.addSubview(InputsLYT)
            
            
            GrupLYT.transform = CGAffineTransform(translationX: 40, y: 0)
            GrupLYT.transform = CGAffineTransform(
                translationX: UserfinderLYT.bounds.width + GrupLYT.bounds.width,
                y: 0
            )

            UIView.animate(
                withDuration: 0.35,
                delay: 0,
                options: [.curveLinear],
                animations: {
                    GrupLYT.transform = .identity
                }
            )
            

            UserfinderLYT.addSubview(ChooseAcountCNT)
            DividerLYT.addSubview(DivideCNT)
            InputsLYT.addSubview(inputsCNT)
            
            NSLayoutConstraint.activate([
                UserfinderLYT.topAnchor.constraint(equalTo: GrupLYT.topAnchor, constant: 20),
                UserfinderLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor , constant: 10),
                UserfinderLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor , constant: -10),
                UserfinderLYT.heightAnchor.constraint(equalToConstant: 70),
                
                    ChooseAcountCNT.topAnchor.constraint(equalTo: UserfinderLYT.topAnchor),
                    ChooseAcountCNT.leadingAnchor.constraint(equalTo: UserfinderLYT.leadingAnchor, constant: 10),
                    ChooseAcountCNT.trailingAnchor.constraint(equalTo: UserfinderLYT.trailingAnchor , constant: -10),
                    ChooseAcountCNT.bottomAnchor.constraint(equalTo: UserfinderLYT.bottomAnchor ),
                    
                DividerLYT.topAnchor.constraint(equalTo: UserfinderLYT.bottomAnchor , constant: 5),
                DividerLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor , constant: 10),
                DividerLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor , constant: -10),
                DividerLYT.heightAnchor.constraint(equalToConstant: 30),
                
                    DivideCNT.topAnchor.constraint(equalTo: DividerLYT.topAnchor),
                    DivideCNT.leadingAnchor.constraint(equalTo: DividerLYT.leadingAnchor , constant: 20),
                    DivideCNT.trailingAnchor.constraint(equalTo: DividerLYT.trailingAnchor , constant: -20),
                    DivideCNT.bottomAnchor.constraint(equalTo: DividerLYT.bottomAnchor),
                    
                InputsLYT.topAnchor.constraint(equalTo: DividerLYT.bottomAnchor , constant: 5),
                InputsLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor , constant: 10),
                InputsLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor , constant: -10),
                InputsLYT.bottomAnchor.constraint(equalTo: GrupLYT.bottomAnchor , constant: -30),
                
                    inputsCNT.topAnchor.constraint(equalTo: InputsLYT.topAnchor),
                    inputsCNT.leadingAnchor.constraint(equalTo: InputsLYT.leadingAnchor , constant: 10),
                    inputsCNT.trailingAnchor.constraint(equalTo: InputsLYT.trailingAnchor , constant: -10),
                    inputsCNT.bottomAnchor.constraint(equalTo: InputsLYT.bottomAnchor),
            ])
        }
        
        
    }
}
