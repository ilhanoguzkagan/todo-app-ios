import Foundation
import CoreData
import Firebase
import SwiftUI

// MARK: - Task Category Structure
struct TaskCategory {
    let id = UUID()
    let name: String
    let emoji: String
    let color: String
    let isSystemDefault: Bool
    
    init(name: String, emoji: String, color: String, isSystemDefault: Bool = false) {
        self.name = name
        self.emoji = emoji
        self.color = color
        self.isSystemDefault = isSystemDefault
    }
}

// MARK: - Category Manager
class CategoryManager: ObservableObject {
    @Published var categories: [TaskCategory] = []
    
    // Default categories with emoji and colors
    private let defaultCategories: [(name: String, emoji: String, color: String)] = [
        ("Work", "💼", "#4285F4"),
        ("Personal", "👤", "#34A853"),
        ("Shopping", "🛒", "#FBBC04"),
        ("Health", "🏥", "#EA4335"),
        ("Learning", "📚", "#9C27B0"),
        ("Travel", "✈️", "#FF9800"),
        ("Finance", "💰", "#607D8B")
    ]
    
    init() {
        loadCategories()
    }
    
    private func loadCategories() {
        categories = defaultCategories.map { TaskCategory(name: $0.name, emoji: $0.emoji, color: $0.color, isSystemDefault: true) }
    }
    
    func addCategory(name: String, emoji: String, color: String) {
        let newCategory = TaskCategory(name: name, emoji: emoji, color: color, isSystemDefault: false)
        categories.append(newCategory)
    }
    
    func getCategory(by name: String) -> TaskCategory? {
        return categories.first { $0.name == name }
    }
    
    func deleteCategory(at index: Int) {
        guard index < categories.count, !categories[index].isSystemDefault else { return }
        categories.remove(at: index)
    }
}

class TaskViewModel: ObservableObject {
    @Published var tasks: [Task] = []
    @Published var selectedCategoryName: String?
    @Published var groupByCategory: Bool = false
    
    private let viewContext: NSManagedObjectContext
    private let authManager: AuthenticationManager
    @Published var categoryManager: CategoryManager
    
    init(viewContext: NSManagedObjectContext, authManager: AuthenticationManager) {
        self.viewContext = viewContext
        self.authManager = authManager
        self.categoryManager = CategoryManager()
        fetchTasks()
    }
    
    // MARK: - Fetch Tasks
    func fetchTasks() {
        guard let userID = authManager.currentUser?.uid else { return }
        
        let request: NSFetchRequest<Task> = Task.fetchRequest()
        
        if let selectedCategoryName = selectedCategoryName {
            request.predicate = NSPredicate(format: "userID == %@ AND categoryName == %@", userID, selectedCategoryName)
        } else {
            request.predicate = NSPredicate(format: "userID == %@", userID)
        }
        
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Task.createdDate, ascending: false)]
        
        do {
            tasks = try viewContext.fetch(request)
        } catch {
            print("Error fetching tasks: \(error)")
        }
    }
    
    // MARK: - Add Task
    func addTask(title: String, description: String = "", category: TaskCategory? = nil) {
        guard let userID = authManager.currentUser?.uid else { return }
        
        let newTask = Task(context: viewContext)
        newTask.id = UUID()
        newTask.title = title
        newTask.taskDescription = description
        newTask.userID = userID
        newTask.isCompleted = false
        newTask.createdDate = Date()
        
        if let category = category {
            newTask.categoryName = category.name
            newTask.categoryEmoji = category.emoji
            newTask.categoryColor = category.color
        }
        
        saveContext()
        fetchTasks()
    }
    
    // MARK: - Update Task
    func updateTask(_ task: Task, title: String, description: String, category: TaskCategory? = nil) {
        task.title = title
        task.taskDescription = description
        
        if let category = category {
            task.categoryName = category.name
            task.categoryEmoji = category.emoji
            task.categoryColor = category.color
        } else {
            task.categoryName = nil
            task.categoryEmoji = nil
            task.categoryColor = nil
        }
        
        saveContext()
        fetchTasks()
    }
    
    // MARK: - Toggle Task Completion
    func toggleTaskCompletion(_ task: Task) {
        task.isCompleted.toggle()
        
        saveContext()
        fetchTasks()
    }
    
    // MARK: - Delete Task
    func deleteTask(_ task: Task) {
        viewContext.delete(task)
        
        saveContext()
        fetchTasks()
    }
    
    // MARK: - Delete Tasks at IndexSet
    func deleteTasks(offsets: IndexSet) {
        withAnimation {
            offsets.map { tasks[$0] }.forEach(viewContext.delete)
            saveContext()
            fetchTasks()
        }
    }
    
    // MARK: - Save Context
    private func saveContext() {
        do {
            try viewContext.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }
    
    // MARK: - Category Methods
    func setSelectedCategory(_ categoryName: String?) {
        selectedCategoryName = categoryName
        fetchTasks()
    }
    
    func clearCategoryFilter() {
        selectedCategoryName = nil
        fetchTasks()
    }
    
    func assignTaskToCategory(_ task: Task, category: TaskCategory?) {
        if let category = category {
            task.categoryName = category.name
            task.categoryEmoji = category.emoji
            task.categoryColor = category.color
        } else {
            task.categoryName = nil
            task.categoryEmoji = nil
            task.categoryColor = nil
        }
        saveContext()
        fetchTasks()
    }
    
    func getTasksByCategory() -> [(categoryName: String?, tasks: [Task])] {
        var groupedTasks: [(categoryName: String?, tasks: [Task])] = []
        
        // Group tasks by category name
        let categoryNames = Set(tasks.compactMap { $0.categoryName })
        
        for categoryName in categoryNames.sorted() {
            let categoryTasks = tasks.filter { $0.categoryName == categoryName }
            if !categoryTasks.isEmpty {
                groupedTasks.append((categoryName: categoryName, tasks: categoryTasks))
            }
        }
        
        // Get uncategorized tasks
        let uncategorizedTasks = tasks.filter { $0.categoryName == nil }
        if !uncategorizedTasks.isEmpty {
            groupedTasks.append((categoryName: nil, tasks: uncategorizedTasks))
        }
        
        return groupedTasks
    }
    
    // MARK: - Computed Properties
    var completedTasks: [Task] {
        tasks.filter { $0.isCompleted }
    }
    
    var incompleteTasks: [Task] {
        tasks.filter { !$0.isCompleted }
    }
    
    var completionRate: Double {
        guard !tasks.isEmpty else { return 0 }
        return Double(completedTasks.count) / Double(tasks.count)
    }
}

// MARK: - Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}