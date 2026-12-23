import UIKit

struct Login_CMPTS {
    let HEADER__CMPT = LOGIN_TITLE_CNT(title: "Login")
}

struct Login_LYTS {
    let HEADER_LYT             = LOGIN_HEADER_LYT()
    
    let GrupLYT =  LOGIN_GROUP_LYT()

    let InputsLYT = LOGIN_INPUTS_LYT()

    let DividerLYT =  LOGIN_DIVIDER_LYT()

    let OutsidelogLYT = LOGIN_OUTSIDE_LOG_LYT()

    let AlternativLYT =  LOGIN_ALTERNATIV_LYT()
}



// Applying the internet call
// Assing the owner and ther Data
// make the Owner visiable on screan
//

@MainActor
class LOGIN_VC: UIViewController {
    let CMPT = Login_CMPTS()
    let LYT = Login_LYTS()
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
    
    
    func Online_POST(body:[String:Any]) async throws -> LOGIN_RES {
        do {
            let data = try await internetcall.POST(
                URI: "\(ServerName.baseURL.rawValue)users/login",
                Body:body
            )
           
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(LOGIN_RES.self, from: data)
            
        } catch let error {
            throw error
        }
    }
    
    func main(){
        let GrupLYT = LYT.GrupLYT
        let AlternativLOG_LYT = LYT.AlternativLYT
        let DividerLYT = LYT.DividerLYT
        let OutsidelogLYT = LYT.OutsidelogLYT
        let AlternativLYT = LYT.AlternativLYT
        
        
        let GrupCNT = LOGIN_CNT()
        let DividerCNT = LOGIN_DIVIDER_CNT()
        let OutsideLogCNT = LOGIN_OUSIDE_CNT()
        let AlternativeCNT =  LOGIN_ALTERNATIVE_CNT()
        
        view.addSubview(GrupLYT)
        view.addSubview(AlternativLOG_LYT)
        
        GrupLYT.addSubview(GrupCNT)
        GrupLYT.addSubview(DividerLYT)
        GrupLYT.addSubview(OutsidelogLYT)
        GrupLYT.addSubview(AlternativLYT)
        
        DividerLYT.addSubview(DividerCNT)
        OutsidelogLYT.addSubview(OutsideLogCNT)
        AlternativLYT.addSubview(AlternativeCNT)
        
        NSLayoutConstraint.activate([
            GrupLYT.topAnchor.constraint(
                equalTo: LYT.HEADER_LYT.bottomAnchor,
                constant: 20
            ),
            GrupLYT.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            GrupLYT.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            
            
            GrupCNT.topAnchor.constraint(equalTo: GrupLYT.topAnchor, constant: 10),
            GrupCNT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
            GrupCNT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            
            
            AlternativLOG_LYT.topAnchor.constraint(equalTo:GrupLYT.bottomAnchor , constant: 10),
            AlternativLOG_LYT.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            AlternativLOG_LYT.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            AlternativLOG_LYT.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
            
            DividerLYT.topAnchor.constraint(equalTo: GrupCNT.bottomAnchor, constant: 10),
            DividerLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
            DividerLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            DividerLYT.heightAnchor.constraint(equalToConstant: 50),
            
                DividerCNT.topAnchor.constraint(equalTo: DividerLYT.topAnchor , constant: 25),
                DividerCNT.leadingAnchor.constraint(equalTo: DividerLYT.leadingAnchor, constant: 20),
                DividerCNT.trailingAnchor.constraint(equalTo: DividerLYT.trailingAnchor, constant: -20),
            
            OutsidelogLYT.topAnchor.constraint(equalTo:DividerLYT.bottomAnchor , constant: 10),
            OutsidelogLYT.leadingAnchor.constraint(equalTo: GrupLYT.leadingAnchor, constant: 20),
            OutsidelogLYT.trailingAnchor.constraint(equalTo: GrupLYT.trailingAnchor, constant: -20),
            OutsidelogLYT.bottomAnchor.constraint(equalTo: GrupLYT.bottomAnchor, constant: -10),
            
            OutsideLogCNT.topAnchor.constraint(equalTo: OutsidelogLYT.topAnchor, constant: 10),
            OutsideLogCNT.leadingAnchor.constraint(equalTo: OutsidelogLYT.leadingAnchor, constant: 20),
            OutsideLogCNT.trailingAnchor.constraint(equalTo: OutsidelogLYT.trailingAnchor, constant: -20),
            OutsideLogCNT.bottomAnchor.constraint(equalTo: OutsidelogLYT.bottomAnchor, constant: -20),
            
            
            AlternativLOG_LYT.topAnchor.constraint(equalTo:GrupLYT.bottomAnchor , constant: 10),
            AlternativLOG_LYT.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            AlternativLOG_LYT.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            AlternativLOG_LYT.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
            
            AlternativeCNT.topAnchor.constraint(equalTo:AlternativLOG_LYT.topAnchor),
            AlternativeCNT.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            AlternativeCNT.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
        ])
        
        GrupCNT.OnclickLogin = {infolabel,email,password  in
            infolabel.textColor = .systemMint
            infolabel.text = "Loading..."
            Task{
                do{
                    let userLogin = try await self.Online_POST(body: [
                        "email":"\(email)",
                        "password":"\(password)"
                    ])
                    
                    if (userLogin.statusCode == 200){
                        infolabel.textColor = .systemGreen
                        infolabel.text = userLogin.message
                    }
                    
                }catch let error as ErrorService_info{
                    switch error.statusCode {
                        case 320:
                                infolabel.textColor = .systemYellow
                                infolabel.text = error.message
                        case 400:
                                infolabel.textColor = .systemRed
                                infolabel.text = error.message
                        case 500:
                                infolabel.textColor = .systemRed
                                infolabel.text = error.message
                    default:
                        return
                    }
                }catch{}
                
            }
                
            }
        }
        
    }
    
    



