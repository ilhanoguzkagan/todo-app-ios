import SwiftUI
import CoreData

struct TaskListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @EnvironmentObject var authManager: AuthenticationManager
    @StateObject private var taskViewModel: TaskViewModel
    
    @State private var showingAddTask = false
    @State private var showingCategoryManagement = false
    @State private var showingCategoryFilter = false
    
    init() {
        // We'll initialize this properly in onAppear
        _taskViewModel = StateObject(wrappedValue: TaskViewModel(
            viewContext: PersistenceController.shared.container.viewContext,
            authManager: AuthenticationManager()
        ))
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Progress Header
                if !taskViewModel.tasks.isEmpty {
                    TaskProgressView(completionRate: taskViewModel.completionRate)
                        .padding()
                        .background(Color(.systemGray6))
                }
                
                // Task List
                List {
                    if taskViewModel.tasks.isEmpty {
                        EmptyTasksView()
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                    } else if taskViewModel.groupByCategory {
                        // Group by Category View
                        ForEach(taskViewModel.getTasksByCategory(), id: \.categoryName) { groupedTasks in
                            Section(groupedTasks.categoryName ?? "No Category") {
                                let incompleteTasks = groupedTasks.tasks.filter { !$0.isCompleted }
                                let completedTasks = groupedTasks.tasks.filter { $0.isCompleted }
                                
                                ForEach(incompleteTasks, id: \.id) { task in
                                    TaskRowView(task: task, taskViewModel: taskViewModel)
                                }
                                
                                ForEach(completedTasks, id: \.id) { task in
                                    TaskRowView(task: task, taskViewModel: taskViewModel)
                                }
                                .onDelete { indexSet in
                                    let tasksToDelete = indexSet.map { groupedTasks.tasks[$0] }
                                    tasksToDelete.forEach { taskViewModel.deleteTask($0) }
                                }
                            }
                        }
                    } else {
                        // Standard View
                        if !taskViewModel.incompleteTasks.isEmpty {
                            Section("To Do") {
                                ForEach(taskViewModel.incompleteTasks, id: \.id) { task in
                                    TaskRowView(task: task, taskViewModel: taskViewModel)
                                }
                                .onDelete { indexSet in
                                    let tasksToDelete = indexSet.map { taskViewModel.incompleteTasks[$0] }
                                    tasksToDelete.forEach { taskViewModel.deleteTask($0) }
                                }
                            }
                        }
                        
                        if !taskViewModel.completedTasks.isEmpty {
                            Section("Completed") {
                                ForEach(taskViewModel.completedTasks, id: \.id) { task in
                                    TaskRowView(task: task, taskViewModel: taskViewModel)
                                }
                                .onDelete { indexSet in
                                    let tasksToDelete = indexSet.map { taskViewModel.completedTasks[$0] }
                                    tasksToDelete.forEach { taskViewModel.deleteTask($0) }
                                }
                            }
                        }
                    }
                }
                .listStyle(PlainListStyle())
                .refreshable {
                    taskViewModel.fetchTasks()
                }
            }
            .navigationTitle("My Tasks")
            .navigationBarTitleDisplayMode(.large)
            .navigationBarItems(
                leading: HStack {
                    Button("Sign Out") {
                        authManager.signOut()
                    }
                    .font(.caption)
                    .foregroundColor(.red)
                    
                    Button(action: {
                        showingCategoryManagement = true
                    }) {
                        Image(systemName: "folder")
                    }
                    .padding(.leading, 8)
                },
                
                trailing: HStack {
                    Button(action: {
                        showingCategoryFilter = true
                    }) {
                        Image(systemName: taskViewModel.selectedCategoryName != nil ? "line.3.horizontal.decrease.circle.fill" : "line.3.horizontal.decrease.circle")
                            .foregroundColor(taskViewModel.selectedCategoryName != nil ? .blue : .primary)
                    }
                    
                    Button(action: {
                        taskViewModel.groupByCategory.toggle()
                    }) {
                        Image(systemName: taskViewModel.groupByCategory ? "list.bullet.below.rectangle" : "list.bullet")
                            .foregroundColor(taskViewModel.groupByCategory ? .blue : .primary)
                    }
                    
                    Button(action: {
                        showingAddTask = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            )
            .sheet(isPresented: $showingAddTask) {
                AddTaskView(taskViewModel: taskViewModel, isPresented: $showingAddTask)
            }
            .sheet(isPresented: $showingCategoryManagement) {
                SimpleCategoryManagementView(categoryManager: taskViewModel.categoryManager)
                    .environmentObject(authManager)
            }
            .sheet(isPresented: $showingCategoryFilter) {
                CategoryFilterView(
                    taskViewModel: taskViewModel,
                    isPresented: $showingCategoryFilter
                )
            }
        }
        .onAppear {
            // Re-initialize the task view model with the correct auth manager
            let newTaskViewModel = TaskViewModel(viewContext: viewContext, authManager: authManager)
            taskViewModel.tasks = newTaskViewModel.tasks
        }
    }
}

struct TaskRowView: View {
    let task: Task
    let taskViewModel: TaskViewModel
    @State private var showingEditTask = false
    
    var body: some View {
        HStack {
            Button(action: {
                withAnimation(.easeInOut(duration: 0.2)) {
                    taskViewModel.toggleTaskCompletion(task)
                }
            }) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompleted ? .green : .gray)
                    .font(.title2)
            }
            .buttonStyle(PlainButtonStyle())
            
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 8) {
                    Text(task.wrappedTitle)
                        .strikethrough(task.isCompleted)
                        .foregroundColor(task.isCompleted ? .secondary : .primary)
                    
                    if task.categoryName != nil {
                        CategoryBadgeView(task: task)
                    }
                    
                    Spacer()
                }
                
                if !task.wrappedDescription.isEmpty {
                    Text(task.wrappedDescription)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture {
            showingEditTask = true
        }
        .sheet(isPresented: $showingEditTask) {
            EditTaskView(task: task, taskViewModel: taskViewModel, isPresented: $showingEditTask)
        }
    }
}

struct CategoryBadgeView: View {
    let task: Task
    
    var body: some View {
        if let categoryName = task.categoryName,
           let categoryEmoji = task.categoryEmoji,
           let categoryColor = task.categoryColor {
            HStack(spacing: 4) {
                Text(categoryEmoji)
                    .font(.caption)
                
                Text(categoryName)
                    .font(.caption2)
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(Color(hex: categoryColor))
            .cornerRadius(8)
        }
    }
}

struct TaskProgressView: View {
    let completionRate: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Progress")
                    .font(.headline)
                Spacer()
                Text("\(Int(completionRate * 100))%")
                    .font(.headline)
                    .foregroundColor(.blue)
            }
            
            ProgressView(value: completionRate)
                .progressViewStyle(LinearProgressViewStyle(tint: .blue))
                .scaleEffect(y: 2)
        }
    }
}

struct EmptyTasksView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            
            Text("No Tasks Yet")
                .font(.title2)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            Text("Tap the + button to add your first task")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 50)
    }
}

struct AddTaskView: View {
    let taskViewModel: TaskViewModel
    @Binding var isPresented: Bool
    
    @State private var title = ""
    @State private var description = ""
    @State private var selectedCategory: TaskCategory?
    @State private var showingCategoryPicker = false
    
    var body: some View {
        NavigationView {
            Form {
                Section("Task Details") {
                    TextField("Title", text: $title)
                        .textFieldStyle(PlainTextFieldStyle())
                    
                    TextField("Description (optional)", text: $description)
                        .textFieldStyle(PlainTextFieldStyle())
                        .lineLimit(3)
                }
                
                Section("Category") {
                    Button(action: {
                        showingCategoryPicker = true
                    }) {
                        HStack {
                            if let category = selectedCategory {
                                Text(category.emoji)
                                Circle()
                                    .fill(Color(hex: category.color))
                                    .frame(width: 12, height: 12)
                                Text(category.name)
                                    .foregroundColor(.primary)
                            } else {
                                Text("No Category")
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("Cancel") {
                    isPresented = false
                },
                
                trailing: Button("Save") {
                    taskViewModel.addTask(title: title, description: description, category: selectedCategory)
                    isPresented = false
                }
                .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
            )
            .sheet(isPresented: $showingCategoryPicker) {
                CategoryPickerView(
                    categories: taskViewModel.categoryManager.categories,
                    selectedCategory: $selectedCategory,
                    isPresented: $showingCategoryPicker
                )
            }
        }
    }
}

struct EditTaskView: View {
    let task: Task
    let taskViewModel: TaskViewModel
    @Binding var isPresented: Bool
    
    @State private var title = ""
    @State private var description = ""
    @State private var selectedCategory: TaskCategory?
    @State private var showingCategoryPicker = false
    
    var body: some View {
        NavigationView {
            Form {
                Section("Task Details") {
                    TextField("Title", text: $title)
                        .textFieldStyle(PlainTextFieldStyle())
                    
                    TextField("Description (optional)", text: $description)
                        .textFieldStyle(PlainTextFieldStyle())
                        .lineLimit(3)
                }
                
                Section("Category") {
                    Button(action: {
                        showingCategoryPicker = true
                    }) {
                        HStack {
                            if let category = selectedCategory {
                                Text(category.emoji)
                                Circle()
                                    .fill(Color(hex: category.color))
                                    .frame(width: 12, height: 12)
                                Text(category.name)
                                    .foregroundColor(.primary)
                            } else {
                                Text("No Category")
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .navigationTitle("Edit Task")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("Cancel") {
                    isPresented = false
                },
                
                trailing: Button("Save") {
                    taskViewModel.updateTask(
                        task,
                        title: title,
                        description: description,
                        category: selectedCategory
                    )
                    isPresented = false
                }
                .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
            )
            .sheet(isPresented: $showingCategoryPicker) {
                CategoryPickerView(
                    categories: taskViewModel.categoryManager.categories,
                    selectedCategory: $selectedCategory,
                    isPresented: $showingCategoryPicker
                )
            }
        }
        .onAppear {
            // Pre-populate fields with existing task data
            title = task.wrappedTitle
            description = task.wrappedDescription
            
            // Pre-select current category if exists
            if let categoryName = task.categoryName {
                selectedCategory = taskViewModel.categoryManager.getCategory(by: categoryName)
            } else {
                selectedCategory = nil
            }
        }
    }
}

struct CategoryPickerView: View {
    let categories: [TaskCategory]
    @Binding var selectedCategory: TaskCategory?
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationView {
            List {
                Section("Select Category") {
                    Button(action: {
                        selectedCategory = nil
                        isPresented = false
                    }) {
                        HStack {
                            Text("No Category")
                                .foregroundColor(.primary)
                            
                            Spacer()
                            
                            if selectedCategory == nil {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    ForEach(categories, id: \.id) { category in
                        Button(action: {
                            selectedCategory = category
                            isPresented = false
                        }) {
                            HStack {
                                Text(category.emoji)
                                    .font(.title3)
                                
                                Circle()
                                    .fill(Color(hex: category.color))
                                    .frame(width: 12, height: 12)
                                
                                Text(category.name)
                                    .foregroundColor(.primary)
                                
                                Spacer()
                                
                                if selectedCategory?.id == category.id {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.blue)
                                }
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
            .navigationTitle("Category")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    isPresented = false
                }
            )
        }
    }
}

struct CategoryFilterView: View {
    @ObservedObject var taskViewModel: TaskViewModel
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationView {
            List {
                Section("Filter by Category") {
                    Button(action: {
                        taskViewModel.setSelectedCategory(nil)
                        isPresented = false
                    }) {
                        HStack {
                            Text("All Tasks")
                                .foregroundColor(.primary)
                            
                            Spacer()
                            
                            if taskViewModel.selectedCategoryName == nil {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    ForEach(taskViewModel.categoryManager.categories, id: \.id) { category in
                        Button(action: {
                            taskViewModel.setSelectedCategory(category.name)
                            isPresented = false
                        }) {
                            HStack {
                                Text(category.emoji)
                                    .font(.title3)
                                
                                Circle()
                                    .fill(Color(hex: category.color))
                                    .frame(width: 12, height: 12)
                                
                                Text(category.name)
                                    .foregroundColor(.primary)
                                
                                let taskCount = taskViewModel.tasks.filter { $0.categoryName == category.name }.count
                                Text("(\(taskCount))")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                
                                Spacer()
                                
                                if taskViewModel.selectedCategoryName == category.name {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.blue)
                                }
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
            .navigationTitle("Filter Tasks")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    isPresented = false
                }
            )
        }
    }
}

struct SimpleCategoryManagementView: View {
    @EnvironmentObject var authManager: AuthenticationManager
    @ObservedObject var categoryManager: CategoryManager
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            List {
                Section("Categories") {
                    ForEach(categoryManager.categories, id: \.id) { category in
                        HStack(spacing: 12) {
                            Text(category.emoji)
                                .font(.title2)
                            
                            Circle()
                                .fill(Color(hex: category.color))
                                .frame(width: 12, height: 12)
                            
                            Text(category.name)
                                .font(.body)
                                .foregroundColor(.primary)
                            
                            Spacer()
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Categories")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    presentationMode.wrappedValue.dismiss()
                }
            )
        }
    }
}

#Preview {
    TaskListView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
        .environmentObject(AuthenticationManager())
}