struct OWNER_RES:Decodable{
    let statusCode: Int
       let data: [String: String]
       let message: String
       let success: Bool
}

struct OWNER_MODEL:Decodable{
    let username:String
    let email:String
    let password:String
    let accessToken:String
    let id:String
    let profileimg:String
    let coverimage:String
}



struct RegisterRequest: Encodable {
    let username: String
    let email: String
}

struct SINGUP_RES:Decodable{
    let statusCode: Int
       let data: [String: String]
       let message: String
       let success: Bool
}


struct SINGUP_MODEL:Decodable {
    let username:String
    let email:String
    let fullname:String
    let location:String
    let isActive:Bool
    let avtar:String
}
