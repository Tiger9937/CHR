
struct FORGETPASSWORD_RES: Decodable {
    let statusCode: Int
    let data: FORGETPASSWORD_MODEL
    let message: String
    let success: Bool
}

struct FORGETPASSWORD_ERROR: Decodable {
    let statusCode: Int
    let message: String
}

struct FORGETPASSWORD_MODEL: Decodable {
    let IsPasswordUpdate: FORGETPASSWORD_USER
    let UserAccessToken: String
}

struct FORGETPASSWORD_USER: Decodable {
    let _id: String
    let username: String
    let email: String
    let fullname: String
    let avtar: String
    let coverimage: String
    let location: String
    let createdAt: String
    let updatedAt: String
    let __v: Int
    let ViewRequest: [String]
}
