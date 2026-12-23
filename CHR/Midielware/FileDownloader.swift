import UIKit



class FileDownlode {
    let internetcall = INTERNET()
    
    private func Online(URL:String) async -> Data? {
        do {
                let data = try await internetcall.GET(
                    URI: URL
                )
                return data
            
        }
        
        catch ErrorService.AllNetworkError.Usernetoff {
            
        } catch ErrorService.AllNetworkError.InvalidURL {
           
        } catch ErrorService.AllNetworkError.ServerError {
            
        } catch ErrorService.AllNetworkError.ServerErrorCode(let statusCode) {
           

        } catch {
           
        
        }
        return nil
    }
    
    func SaveImage(Data data: Data) throws -> String {

            guard UIImage(data: data) != nil else {
                throw NSError(
                    domain: "FileDownlode",
                    code: 3,
                    userInfo: [
                        NSLocalizedDescriptionKey: "Data is not a valid image"
                    ]
                )
            }
        
        let documentsURL = FileManager.default.urls(
                for: .documentDirectory,
                in: .userDomainMask
        )[0]

            let fileName = UUID().uuidString + ".jpg"

            let fileURL = documentsURL.appendingPathComponent(fileName)
            try data.write(to: fileURL)

            return fileName
    }
    
    
    func SaveImag_Temporary(Data data: Data) throws -> String {
        guard UIImage(data: data) != nil else {
            throw NSError(
                domain: "FileDownlode",
                code: 3,
                userInfo: [
                    NSLocalizedDescriptionKey: "Data is not a valid image"
                ]
            )
        }

        let ImgName = UUID().uuidString + ".jpg"

        let TemporaryPath = FileManager.default.temporaryDirectory

        let fileUrl = TemporaryPath.appendingPathComponent(ImgName)

        try data.write(to: fileUrl)
        return ImgName
    }
    
    func ImgDonwlode(URL: String , SaveType:Save) async -> String {

        do {
            let NewRawImg = await Online(URL: URL)

            guard let imageData = NewRawImg else {
                return "Noimg"
            }
            
            if(SaveType == Save.Permanently){
                let path = try SaveImage(Data: imageData)
                return path
            }else{
                let path = try SaveImag_Temporary(Data: imageData)
                return path
            }
            
        } catch {
            return "Noimg"
        }
    }
    
    func FileDitacter(path: String , FileAt:Save) -> UIImage {
        if (path == "Noimg"){
            return UIImage(systemName: "person.circle.fill")!
        }else{
            
            
            if (FileAt == Save.Temporary){
                let temporaryURL = FileManager.default.temporaryDirectory
                let temporaryPath = temporaryURL.appendingPathComponent(path).path
            
                return UIImage(contentsOfFile: temporaryPath) ?? UIImage(systemName: "person.circle.fill")!
            }else if(FileAt == Save.Permanently) {
                let documentsURL = FileManager.default.urls(
                        for: .documentDirectory,
                        in: .userDomainMask
                )[0]
                    
                let Fullpath = documentsURL.appendingPathComponent(path).path
                
                return UIImage(contentsOfFile: Fullpath) ?? UIImage(systemName: "person.circle.fill")!
            }else{
                return UIImage(systemName: "person.circle.fill")!
            }
            
        }
    }
}


