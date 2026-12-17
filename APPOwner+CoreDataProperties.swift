//
//  APPOwner+CoreDataProperties.swift
//  CHR
//
//  Created by jagannath sahoo on 02/12/26.
//
//

public import Foundation
public import CoreData


public typealias APPOwnerCoreDataPropertiesSet = NSSet

extension APPOwner {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<APPOwner> {
        return NSFetchRequest<APPOwner>(entityName: "APPOwner")
    }

    @NSManaged nonisolated public var accesstoken: String?
    @NSManaged nonisolated public var email: String?
    @NSManaged nonisolated public var username: String?
    @NSManaged nonisolated public var password: String?
    @NSManaged nonisolated public var profileimg: String?
    @NSManaged nonisolated public var coverimage: String?
    @NSManaged nonisolated public var id_: UUID?

}

extension APPOwner : Identifiable {

}
