//
//  ContentView.swift
//  bottomsheet
//
//  Created by juny kallukalam on 4/20/23.
//
import SwiftUI

struct ContentView: View {
    @State private var isSheetShowing = false
    @State private var selectedTab = 0
    let names = ["Juny", "Joe", "Sam"]
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationView {
                List {
                    ForEach(names, id: \.self) { name in
                        Button(action: {
                            isSheetShowing = true
                        }) {
                            HStack {
                                Text(name)
                                    .font(.body)
                                    .fixedSize(horizontal: false, vertical: true)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .font(.subheadline.weight(.bold))
                                    .foregroundColor(Color.gray)
                                    .accessibilityHidden(true)
                            }
                            .padding()
                        }
                    }
                }
                .navigationTitle("List")
                .sheet(isPresented: $isSheetShowing, content: {
                    SheetContent(closeAction: { isSheetShowing = false })
                })
            }
            .tabItem {
                Image(systemName: "mic.fill")
                Text("Microphone")
            }
            .tag(0)
            
            NavigationView {
                Text("Keyboard")
            }
            .tabItem {
                Image(systemName: "keyboard")
                Text("Keyboard")
            }
            .tag(1)
            
            NavigationView {
                Text("Four Square")
            }
            .tabItem {
                Image(systemName: "rectangle.grid.1x2.fill")
                Text("Four Square")
            }
            .tag(2)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            ContentView()
                .dynamicTypeSize(.medium)
                .previewDisplayName("ContentView - Medium")
            
            ContentView()
                .dynamicTypeSize(.accessibility5)
                .previewDisplayName("ContentView - AX5")
            
            SheetContent(closeAction: {})
                .dynamicTypeSize(.medium)
                .previewDisplayName("SheetContent - Medium")
            
            SheetContent(closeAction: {})
                .dynamicTypeSize(.accessibility5)
                .previewDisplayName("SheetContent - AX5")
        }
    }
}

struct SheetContent: View {
    let closeAction: () -> Void
    @State private var amountText = "100"
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Sheet Heading")
                    .font(.headline)
                    .fixedSize(horizontal: false, vertical: true)
                
                Spacer()
                
                Button(action: {
                    closeAction()
                }) {
                    Image(systemName: "xmark")
                        .font(.headline)
                        .frame(minWidth: 44, minHeight: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("Close")
            }
            .padding(.horizontal)
            .padding(.top)
            
            ScrollView(.vertical) {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Sender")
                        .font(.headline)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("555-5555-5555")
                        .fixedSize(horizontal: false, vertical: true)
                    
                    Text("Amount")
                        .font(.headline)
                        .fixedSize(horizontal: false, vertical: true)
                    HStack {
                        Text("$")
                        TextField("Amount", text: $amountText)
                            .keyboardType(.decimalPad)
                            .frame(minWidth: 100, maxWidth: .infinity)
                            .multilineTextAlignment(.trailing)
                            .foregroundColor(Color.gray)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    .font(.title2)
                    
                    Text("Status")
                        .font(.headline)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Your payment was sent on March and is waiting to be received.")
                        .fixedSize(horizontal: false, vertical: true)
                    
                    Text("From")
                        .font(.headline)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Checking...123")
                        .fixedSize(horizontal: false, vertical: true)
                    
                    Text("Memo")
                        .font(.headline)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Happy Birthday")
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .padding(.vertical)
            }
        }
        .padding()
    }
}
