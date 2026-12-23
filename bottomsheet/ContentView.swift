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
                        ContactListRow(name: name) {
                            isSheetShowing = true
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
        ContentView()
    }
}

struct SheetContent: View {
    let closeAction: () -> Void
    @State private var amountText = "100"
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                SectionHeading("Sheet Heading", font: .system(size: 18, weight: .bold))
                
                Spacer()
                
                Button(action: {
                    closeAction()
                }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .bold))
                }
            }
            .padding(.horizontal)
            .padding(.top)
            
            Spacer()
            
            VStack(alignment: .leading, spacing: 20) {
                DetailRow(title: "Sender", value: "555-5555-5555")
                
                EditableDetailRow(title: "Amount") {
                    HStack {
                        Text("$")
                        TextField("", text: $amountText)
                            .keyboardType(.decimalPad)
                            .frame(width: 100)
                            .multilineTextAlignment(.trailing)
                            .foregroundColor(Color.gray)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    .font(.system(size: 24))
                }
                
                DetailRow(
                    title: "Status",
                    value: "Your payment was sent on March and is waiting to be received."
                )
                
                DetailRow(title: "From", value: "Checking...123")
                
                DetailRow(title: "Memo", value: "Happy Birthday")
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .padding()
    }
}
