//
//  SportsForm.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/29/23.
//

import SwiftUI

struct SportsForm: View {
    
    struct Fault: Identifiable {
        let id = UUID()
        let message: String
    }
    
    enum FocusedField {
        case sportName, sportDescription, sportStatus
    }
    
    class sportFormViewModel: ObservableObject {
        
        @Published var faults = [Fault]()
        
        func saveSportForm(sportFormState: SportFormState) -> Bool {
            if (validate(viewState: sportFormState)) {
                return true
            }
            return false
        }
        
        private func validate(viewState: SportFormState) -> Bool {
            
            faults.removeAll()
            
            if viewState.sportName.isEmpty {
                faults.append(Fault(message: "Sport Name Required!"))
            }
            
            if viewState.sportDescription.isEmpty {
                faults.append(Fault(message: "Sport Description Required!"))
            }
            
            //            if viewState.selectedSportStatus.isEmpty {
            //                faults.append(Fault(message: "Sport Status Required!"))
            //            }
            
            return faults.count == 0
        }
    }
    
    struct SportFormState {
        var sportName: String = ""
        var sportDescription: String = ""
        var selectedSportStatus: String = ""
    }
    
    
    
    @State private var sportName = ""
    @State private var sportDescription = ""
    @State private var sportSignificance = ""
    @State private var sportStatus = ""
    @State private var pickerValues: [String] = ["", ""]
    @Environment(\.presentationMode) var presentationMode
    @AppStorage("SportNameKey") var saveSportName = ""
    @AppStorage("SportDescriptionKey") var saveSportDescription = ""
    @AppStorage("SportSignificanceKey") var saveSportStatus = ""
    @AppStorage("savedSportCards") var savedSportCards : [SportCard] = []
    @FocusState private var fieldFocus: FocusedField?
    @State private var sportFormState = SportFormState()
    @ObservedObject private var sportFormVM = sportFormViewModel()
    @State private var sportStatusValues = ["In Progress", "Completed"]
    @State private var selectedSportStatus = "Completed"
    
    
    var body: some View {
        NavigationView {
            Form {
                Section() {
                    TextField("Sport Name", text: $sportFormState.sportName)
                        .focused($fieldFocus, equals: .sportName)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: sportName) {
                            self.saveSportName = sportName
                        }
                        .onAppear {
                            self.sportName = saveSportName
                        }
                        .font(.system(size: 15, design: .default))
                    
                    TextField("Sport Description", text: $sportFormState.sportDescription)
                        .focused($fieldFocus, equals: .sportDescription)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: sportDescription) {
                            self.saveSportDescription = sportDescription
                        }
                        .onAppear {
                            self.sportDescription = saveSportDescription
                        }
                        .font(.system(size: 15, design: .default))
                    
                    Picker("Sport Status", selection: $sportFormState.selectedSportStatus) {
                        //                        Text("").tag("")
                        ForEach(sportStatusValues, id: \.self) {
                            Text($0)
                        }
                        .pickerStyle(.wheel)
                        //                        .font(.system(size: 15, design: .default))
                        
                    }.font(.system(size: 15, design: .default))
                        .foregroundColor(Color.gray)
                        .focused($fieldFocus, equals: .sportStatus)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: sportStatus) {
                            self.saveSportStatus = sportStatus
                        }
                        .onAppear {
                            self.sportStatus = saveSportStatus
                        }
                    
                    ForEach(sportFormVM.faults, id: \.id) {
                        fault in
                        Text(fault.message).foregroundColor(Color.red)
                    }
                }
                
                Button(action: {
                    let selectedStatus = sportFormState.selectedSportStatus == "" ? "In Progress" : sportFormState.selectedSportStatus
                    if sportFormVM.saveSportForm(sportFormState: sportFormState) == true {
                        savedSportCards.append(SportCard(id: savedSportCards.count + 1, name: sportFormState.sportName, description: sportFormState.sportDescription, status: selectedStatus))
                        
                        sportFormState.sportName = ""
                        sportFormState.sportDescription = ""
                        sportFormState.selectedSportStatus = ""
                        
                        
                    }
                    
                    fieldFocus = nil
                }, label: {
                    Text("Add")
                        .frame(maxWidth: 400, maxHeight: 40)
                        .cornerRadius(6)
                    //.padding()
                    
                }).buttonStyle(.borderedProminent)
                    .tint(.blue)
                
                
                Section("Sports") {
                    List {
                        ForEach(savedSportCards.indices, id: \.self) { index in
                            Section {
                                Text("\(savedSportCards[index].description)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                //                                  Text("\(savedSportCards[index].status)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                Picker("Sport Status", selection: $savedSportCards[index].status) {
                                    //                        Text("").tag("")
                                    ForEach(sportStatusValues, id: \.self) {
                                        Text($0)
                                    }
                                    .pickerStyle(.wheel)
                                    //                        .font(.system(size: 15, design: .default))
                                    
                                }.font(.system(size: 15, design: .default))
                                    .foregroundColor(Color.gray)
                                //                                      .focused($fieldFocus, equals: .sportStatus)
                                    .textContentType(.givenName)
                                    .submitLabel(.next)
                                    .onChange(of: pickerValues[0]) {
                                        
                                        savedSportCards[0].status = pickerValues[0]
                                        self.saveSportStatus = sportStatus
                                    }
                                    .onAppear {
                                        self.sportStatus = saveSportStatus
                                    }
                            } header: {
                                Text("\(savedSportCards[index].name)").foregroundColor(Color.blue)
                                    .font(.system(size: 22))
                            }
                            
                        }.onDelete(perform: { indexSet in
                            savedSportCards.remove(atOffsets: indexSet)
                        })
                    }
                }.textCase(nil).font(.system(size: 26)).fontWeight(.semibold)
                
            }.navigationTitle("Sport").navigationBarItems(
                trailing:
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark")
                    }
            )
        }.background(Color.blue).scrollContentBackground(.hidden)
    }
}

#Preview {
    SportsForm()
}

struct SportCard: Identifiable, Codable {
    var id: Int
    var name: String
    var description: String
    var status: String
    
    init(id: Int, name: String, description: String, status: String) {
        self.id = id
        self.name = name
        self.description = description
        self.status = status
    }
}

enum SportCardKeys: CodingKey {
    case id
    case name
    case description
    case status
}
