//
//  Owner+CoreDataProperties.swift
//  CHR
//
//  Created by jagannath sahoo on 02/12/26.
//
//

public import Foundation
public import CoreData


public typealias OwnerCoreDataPropertiesSet = NSSet

extension Owner {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Owner> {
        return NSFetchRequest<Owner>(entityName: "Owner")
    }

    @NSManaged nonisolated public var accesstoken: String?
    @NSManaged nonisolated public var email: String?
    @NSManaged nonisolated public var username: String?

}

extension Owner : Identifiable {

}
