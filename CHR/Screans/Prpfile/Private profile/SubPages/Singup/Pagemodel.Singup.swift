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
}
