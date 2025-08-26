import Foundation
import CoreData

extension Task {
    
    @nonobjc public class func fetchRequest() -> NSFetchRequest<Task> {
        return NSFetchRequest<Task>(entityName: "Task")
    }
    
    @NSManaged public var id: UUID?
    @NSManaged public var title: String?
    @NSManaged public var taskDescription: String?
    @NSManaged public var isCompleted: Bool
    @NSManaged public var userID: String?
    @NSManaged public var createdDate: Date?
    @NSManaged public var categoryName: String?
    @NSManaged public var categoryEmoji: String?
    @NSManaged public var categoryColor: String?
    
    public var wrappedTitle: String {
        title ?? "Untitled Task"
    }
    
    public var wrappedDescription: String {
        taskDescription ?? ""
    }
    
    public var wrappedUserID: String {
        userID ?? ""
    }
    
    public var wrappedCreatedDate: Date {
        createdDate ?? Date()
    }
}

extension Task: Identifiable {
    
}