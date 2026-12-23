
struct LOGIN_RES:Decodable{
       let statusCode: Int
       let data:LOGIN_MODEL
       let message: String
       let success: Bool
}

struct LOGIN_ERROR:Decodable{
    let statusCode:String
    let message:String
}

struct LOGIN_MODEL:Decodable{
    let user: LOGIN_USER
    let UserAccessToken: String
}

struct LOGIN_USER:Decodable{
    let username:String
    let email:String
    let fullname:String
    let avtar:String
    let coverimage:String
    let location:String
}


