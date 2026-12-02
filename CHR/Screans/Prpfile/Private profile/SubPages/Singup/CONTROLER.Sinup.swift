import UIKit

struct Singin_CMPTS {
     let HEADER__CMPT = SINGIN_TITLE_CNT(title: "Singup")
}

struct Singin_LYTS {
    let HEADER_LYT             = SINGUP_HEADER_LYT()
    let GRUP_LYT           = SINGUP_GROUP_LYT()
    let OUTSIDE_LOG_LYT    = SINGUP_OUTSIDE_LOG_LYT()
    let DividerLYT        = SINGUP_DIVIDER_LYT()
    let ALTERNATIV_LYT     = SINGUP_ALTERNATIV_LYT()
    
    // let SINGUP_INPUTS_LYT = SINGUP_INPUTS_LYT()
    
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
    
    
    func Online(Emailid:String) async -> ALLCHATS_RES_LIST? {
        do {
            // http://localhost:8000/Api/v1/users/OTPSendOnemail?userEmail=jagannathsahoo367900@gmail.com
            
                let data = try await internetcall.GET(
                    URI: "\(ServerName.baseURL.rawValue)/users/OTPSendOnemail?userEmail=\(Emailid)"
                )
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                
                return try decoder.decode(ALLCHATS_RES_LIST.self, from: data)
                
        }
        catch {
            let (WentWorng, Retrybutton) = ERRORVIEW.WentWorng(
                ErrorTitle: "Somthing Went Worng",
                Descrption: "Anable to connect to the server. We couldn't connect to our server right now If the problem continues, please try again later."
            )
        }
        return nil
    }
    
    
    func main(){
        let GrupLYT = LYT.GRUP_LYT
        let AlternativLOG_LYT = LYT.ALTERNATIV_LYT
        let DividerLYT =  LYT.DividerLYT
        let OutsidelogLYT = LYT.OUTSIDE_LOG_LYT
        // let InputLYT  = LYT.SINGUP_INPUTS_LYT
        
        
        // let GrupCNT = SINGIN_CNT()
        let DividerCNT = SINGIN_DIVIDER_CNT()
        let OutsideLogCNT = SINGIN_OUSIDE_CNT()
        let AlternativeCNT = SINGIN_ALTERNATIVE_CNT()
        let VerificationCNT =  EMAIL_VERIFICATION_CNT(TotalSeconds: 300)
        
        view.addSubview(GrupLYT)
        view.addSubview(AlternativLOG_LYT)
        
        // GrupLYT.addSubview(GrupCNT)
        GrupLYT.addSubview(VerificationCNT)
        GrupLYT.addSubview(DividerLYT)
        GrupLYT.addSubview(OutsidelogLYT)
        
        DividerLYT.addSubview(DividerCNT)
        OutsidelogLYT.addSubview(OutsideLogCNT)
        AlternativLOG_LYT.addSubview(AlternativeCNT)
        
        VerificationCNT.onResetTapped = {
            return 300
        }
        
        VerificationCNT.onVarifingTapped = { Data in print(Data)
            if(Data == ""){
                return 400
            }else if(Data.count != 4){
                return 420
            }else if(Data == "1234"){ // worng otp
                return 230
            }else if(Data == "1233"){ // otp expier
                return 220
            }else{
                return 200
            }
        }
        
        
        NSLayoutConstraint.activate([
            GrupLYT.topAnchor.constraint(
                equalTo: LYT.HEADER_LYT.bottomAnchor,
                constant: 20
            ),
            GrupLYT.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            GrupLYT.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            
//            GrupCNT.topAnchor.constraint(equalTo: GrupLYT.topAnchor, constant: 20),
//            GrupCNT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
//            GrupCNT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            
            VerificationCNT.topAnchor.constraint(equalTo:GrupLYT.topAnchor ),
            VerificationCNT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
            VerificationCNT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            VerificationCNT.heightAnchor.constraint(equalToConstant: 200),
            
            DividerLYT.topAnchor.constraint(equalTo: VerificationCNT.bottomAnchor, constant: 10),
            DividerLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
            DividerLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            DividerLYT.heightAnchor.constraint(equalToConstant: 50),
            
                DividerCNT.topAnchor.constraint(equalTo: VerificationCNT.bottomAnchor, constant: 25),
                DividerCNT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
                DividerCNT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            
            OutsidelogLYT.topAnchor.constraint(equalTo:DividerLYT.bottomAnchor , constant: 10),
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


