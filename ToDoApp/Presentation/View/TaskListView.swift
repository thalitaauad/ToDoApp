//
//  TaskListView.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 03/08/25.
//

import SwiftUI

public struct TaskListView: View {
    let controller: TaskListViewController
    @ObservedObject var viewModel: TaskListViewModel

    @State private var newTitle: String = ""
    @State private var dueToday: Bool = false
    @State private var selectedFilter: Int = 0

    public init(controller: TaskListViewController, viewModel: TaskListViewModel) {
        self.controller = controller
        self.viewModel = viewModel
    }

    public var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                HStack {
                    TextField("Nova tarefa...", text: $newTitle)
                        .textFieldStyle(.roundedBorder)
                    Button("Add") {
                        controller.onAddTapped(title: newTitle, dueToday: dueToday)
                        newTitle = ""
                        dueToday = false
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal)

                Toggle("Vence hoje", isOn: $dueToday)
                    .padding(.horizontal)

                Picker("Filtro", selection: $selectedFilter) {
                    Text("Todas").tag(0)
                    Text("Ativas").tag(1)
                    Text("Concluídas").tag(2)
                    Text("Hoje").tag(3)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .onChange(of: selectedFilter) { _, v in
                    let f: TaskListViewModel.Filter = [.all, .active, .completed, .today][v]
                    controller.onFilterChanged(f)
                }

                content
                    .animation(.default, value: viewModel.state)
            }
            .navigationTitle("ToDoApp")
            .onAppear { controller.onAppear() }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView().frame(maxWidth: .infinity, maxHeight: .infinity)
        case .empty:
            VStack(spacing: 8) {
                Text("Nada por aqui 👀").font(.headline)
                Text("Crie sua primeira tarefa").foregroundStyle(.secondary)
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
        case .error(let msg):
            Text("Erro: \(msg)").foregroundColor(.red).padding()
        case .content(let items):
            List(items) { item in
                HStack {
                    Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                        .onTapGesture { controller.onToggle(id: item.id) }
                    VStack(alignment: .leading) {
                        Text(item.title)
                        if let d = item.dueDate {
                            Text(d.formatted(date: .abbreviated, time: .omitted))
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                    Spacer()
                }
            }
        }
    }
}

struct TaskListView_Previews: PreviewProvider {
    static var previews: some View {
        // Seed simples para aparecer conteúdo no preview
        let service = LocalTaskService(seed: [
            Task(title: "Ler vaga"),
            Task(title: "Implementar preview", isDone: true),
            Task(title: "Refinar UI", dueDate: .now)
        ])

        let repo = TaskRepositoryImpl(service: service)
        let listUC = ListTasksUseCaseImpl(repository: repo)
        let addUC = AddTaskUseCaseImpl(repository: repo)
        let toggleUC = ToggleTaskUseCaseImpl(repository: repo)

        let vm = TaskListViewModel(listTasks: listUC, addTask: addUC, toggleTask: toggleUC)
        let controller = TaskListViewController(viewModel: vm)

        return TaskListView(controller: controller, viewModel: vm)
            .previewDisplayName("TaskList")
            .environment(\.locale, .init(identifier: "pt_BR"))
    }
}
