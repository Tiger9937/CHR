enum ErrorService{
    enum AllNetworkError: Error {
        case Usernetoff(code: Int)
        case InvalidURL(code: Int)
        case ServerError(code: Int)
        case ServerErrorCode(statusCode: Int)
        case message(message:String)
    }
}

struct ErrorService_info:Error{
    let statusCode:Int
    let message:String
}


enum ServerName: String {
    case baseURL = "http://localhost:8000/Api/v1/"
}


enum StatusCODE: String, Decodable{
    case pending
    case accepted
    case denied
}

enum Save: String{
    case Temporary
    case Permanently
}

enum StatusDispatch: String, Decodable{
    case delaverd
    case panding
    case notdelaverd
}

enum MessageDirection: Int16 {
    case incoming = 0
    case outgoing = 1
}

enum imageColocation:String , CaseIterable{
    case MorningBoy1 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797142174/Dreamy_Sunset_Sky_with_Daisy_Boy_ddercw.png"
    case MorningBoy2 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797156639/900ddb46-cd26-4abb-8962-1585819c9525_gcp8tx.png"
    case MorningBoy3 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797471650/Contemplative_Hiker_in_a_Sunlit_Forest_a6mepi.png"
    case MorningBoy4 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797472475/Dreamy_Morning_Beach_Guitarist_lu9pma.png"
    case MorningBoy5 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797472924/Sunlit_Anime_Gym_Workout_ur429b.png"
    
    case MorningGirl1 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797156584/5c6822ce-b77a-4c58-96d3-1d3e9eabb81c_a7wnat.png"
    case MorningGirl2 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797156905/29a45e70-503c-46a5-91b7-01a97e85484c_rbxtxa.png"
//    case MorningGirl3 = ""
//    case MorningGirl4 = ""
//    case MorningGirl5 = ""
    
    case MorningPat1 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797156411/5f3e4473-e13f-4aab-917b-3b63c37ac50e_iulkf1.png"
    case MorningPat2 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797156611/fcefd917-ab88-4414-a261-3dd6e324f3be_1_k6dlnb.png"
    case MorningPat3 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797157144/f84cd519-197c-4bef-b9d0-42f6f1266862_1_mcrdif.png"
    case MorningPat4 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797156790/c0e23d6c-b4c2-4b41-a3a1-c1fad4adde8e_xunma7.png"
    case MorningPat5 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797479094/Golden_Retriever_in_a_Sunlit_Forest_k9nyxw.png"
    

    
    case EvningBoy1 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797142540/ba5277db-cbae-4bcb-a4c6-db61bb183ea0_xpolhy.png"
    case EvningBoy2 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797482091/Bridge_No._27_at_Sunset_svzw9y.png"
    case EvningBoy3 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797473583/Sunset_Ride_Along_the_Coast_u4ye77.png"
    case EvningBoy4 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797474214/Sunset_Rain_Reverie_djvulx.png"
    
    case EvningGirls1 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797154401/c5953bc1-6ae0-4f1b-aa99-d80656f8c215_rrwttt.png"
    case EvningGirls2 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797143044/1WfmU4hSqrXZiy-sa6yNweZUsUR3Y7Z5SWwJAS510T53rew66ZXy3zLGij6JAUEMp0XdIiGg0WyUSjO-GYkZIoPBxmHJlNiDGSg4eOeSUZNKRnZWqyEyYiYOE3z6fu3IexqphWkHp5ASH4r6Tk4DuVaSM73IJKV4kGm8HK5iB3I3MPfYceAVX1xRM3h4-97d_yzgomv.jpg"
    case EvningGirls3 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797157116/e8b7e435-9cd5-4d17-a336-b3cee1f66b39_bh9pak.png"
//    case EvningGirls4 = ""
//    case EvningGirls5 = ""
//
//    case EvningPat1 = ""
//    case EvningPat2 = ""
//    case EvningPat3 = ""
//    case EvningPat4 = ""
//    case EvningPat5 = ""
    
    
    
    
    case NightBoy1 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797157964/dc3fc146-ac6c-4318-ac42-cfc0fb8995f5_zbuhwd.png"
    case NightBoy2 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797475048/Moonlit_Clash_with_a_Black_Panther_qhvnmy.png"
    case NightBoy3 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797475719/Midnight_Rifle_Burst_in_the_Ruins_r7xo3a.png"
    case NightBoy4 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797476353/Bloodstained_Kitsune_Mask_in_the_Moonlit_Forest_xhw3ve.png"
    case NightBoy5 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797477432/Moonlit_Rooftop_Reading_with_a_Sleeping_Puppy_jswelv.png"
    
    case NightGirls1 = "https://res.cloudinary.com/dwbjaa3ng/image/upload/v1797142770/Pastel_Nighttime_Kawaii_Heart_Room_1_nsv9vf.png"
//    case NightGirls2 = ""
//    case NightGirls3 =
//    case NightGirls4 =
//    case NightGirls5 =
//
//    case NightPat1 =
//    case NightPat2 =
//    case NightPat3 =
//    case NightPat4 =
//    case NightPat5 =
}
