//
//  ContentView.swift
//  objectTest
//
//  Created by 장은석 on 8/13/25.
//

import SwiftUI

// 공통 ViewModel
class CounterViewModel: ObservableObject {
    @Published var count = 0
    
    func increment() {
        count += 1
    }
}

struct ParentView: View {
    
    @State private var tick = 0
    @StateObject private var observedVM = CounterViewModel()
    
    var body: some View {
        
        VStack(spacing: 40) {
            HStack(spacing: 16) {
                Button("부모 리렌더") {
                    tick += 1
                }
                Text("tick: \(tick)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Text("StateObject 예제")
                .font(.headline)
            StateObjectExample()

            Divider()

            Text("ObservedObject 예제")
                .font(.headline)
//            ObservedObjectExample()
            ObservedObjectExample(viewModel: observedVM)
        }
        .padding()
    }
}

// MARK: - StateObject 예제
struct StateObjectExample: View {
    @StateObject private var viewModel = CounterViewModel()

    var body: some View {
        VStack {
            Text("Count: \(viewModel.count)")
                .font(.title)
            Button("증가") {
                viewModel.increment()
            }
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(8)
    }
}

// MARK: - ObservedObject 예제
struct ObservedObjectExample: View {
    // 부모가 매번 새로 만드는 ViewModel
//    @ObservedObject var viewModel = CounterViewModel()
    @ObservedObject var viewModel: CounterViewModel

    var body: some View {
        VStack {
            Text("Count: \(viewModel.count)")
                .font(.title)
            Button("증가") {
                viewModel.increment()
            }
        }
        .padding()
        .background(Color.red.opacity(0.1))
        .cornerRadius(8)
    }
}

#Preview {
    ParentView()
}
