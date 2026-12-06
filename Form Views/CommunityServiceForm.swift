//
//  CommunityServiceForm.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/29/23.
//

import SwiftUI

struct CommunityServiceForm: View {
    struct Guilty: Identifiable {
        let id = UUID()
        let message: String
    }
    
    class opportunityFormViewModel: ObservableObject {
        
        @Published var guilties = [Guilty]()
        
        func saveOpportunityForm(opportunityFormState: OpportunityFormState) -> Bool {
            if (validate(viewState: opportunityFormState)) {
                return true
            }
            return false
        }
        
        private func validate(viewState: OpportunityFormState) -> Bool {
            
            guilties.removeAll()
            
            if viewState.opportunityName.isEmpty {
                guilties.append(Guilty(message: "Opportunity Name Required!"))
            }
            
            if viewState.opportunityDescription.isEmpty {
                guilties.append(Guilty(message: "Opportunity Description Required!"))
            }
            
            //            if viewState.selectedOpportunityStatus.isEmpty {
            //                guilties.append(Guilty(message: "Opportunity Status Required!"))
            //            }
            
            if viewState.communityServiceHours.isEmpty {
                guilties.append(Guilty(message: "Total Community Service Hours Required!"))
            }
            
            return guilties.count == 0
        }
    }
    
    struct OpportunityFormState {
        var opportunityName: String = ""
        var opportunityDescription: String = ""
        var selectedOpportunityStatus: String = ""
        var communityServiceHours: String = ""
    }
    
    enum FocusedField {
        case opportunityName, opportunityDescription, opportunityStatus, communityServiceHours
    }
    
    @State private var pulsate: Bool = false
    @Environment(\.presentationMode) var presentationMode
    @State private var opportunityName = ""
    @State private var opportunityDescription = ""
    @State private var opportunityStatus = ""
    @State private var communityServiceHours = ""
    @State private var pickerValues: [String] = ["", ""]
    @AppStorage("OpportunityNameKey") var saveOpportunityName = ""
    @AppStorage("OpportunityDescriptionKey") var saveOpportunityDescription = ""
    @AppStorage("OpportunitySignificanceKey") var saveOpportunityStatus = ""
    @AppStorage("CommunityServiceHoursKey") var saveCommunityServiceHours = ""
    @AppStorage("savedCommunityServiceCards") var savedCommunityServiceCards: [CommunityServiceCard] = []
    @FocusState private var fieldFocus: FocusedField?
    @State private var opportunityFormState = OpportunityFormState()
    @ObservedObject private var opportunityFormVM = opportunityFormViewModel()
    @State private var opportunityStatusValues = ["In Progress", "Completed"]
    @State private var selectedOpportunityStatus = "Completed"
    
    
    init() {
        UITableView.appearance().backgroundColor = .systemTeal
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section() {
                    TextField("Opportunity Name", text: $opportunityFormState.opportunityName)
                        .focused($fieldFocus, equals: .opportunityName)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: opportunityName) {
                            self.saveOpportunityName = opportunityName
                        }
                        .onAppear {
                            self.opportunityName = saveOpportunityName
                        }
                        .font(.system(size: 15, design: .default))
                    
                    TextField("Opportunity Description", text: $opportunityFormState.opportunityDescription)
                        .focused($fieldFocus, equals: .opportunityDescription)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: opportunityDescription) {
                            self.saveOpportunityDescription = opportunityDescription
                        }
                        .onAppear {
                            self.opportunityDescription = saveOpportunityDescription
                        }
                        .font(.system(size: 15, design: .default))
                    
                    
                    TextField("Total Community Service Hours", text: $opportunityFormState.communityServiceHours)
                        .focused($fieldFocus, equals: .communityServiceHours)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: communityServiceHours) {
                            self.saveCommunityServiceHours = communityServiceHours
                        }
                        .onAppear {
                            self.communityServiceHours = saveCommunityServiceHours
                        }
                        .font(.system(size: 15, design: .default))
                    
                    Picker("Opportunity Status", selection: $opportunityFormState.selectedOpportunityStatus) {
                        //                        Text("").tag("")
                        ForEach(opportunityStatusValues, id: \.self) {
                            Text($0)
                        }
                        .pickerStyle(.wheel)
                        //                        .font(.system(size: 15, design: .default))
                        
                    }.font(.system(size: 15, design: .default))
                        .foregroundColor(Color.gray)
                        .focused($fieldFocus, equals: .opportunityStatus)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: opportunityStatus) {
                            self.saveOpportunityStatus = opportunityStatus
                        }
                        .onAppear {
                            self.opportunityStatus = saveOpportunityStatus
                        }
                    
                    ForEach(opportunityFormVM.guilties, id: \.id) {
                        guilty in
                        Text(guilty.message).foregroundColor(Color.red)
                    }
                }
                
                Button(action: {
                    if opportunityFormVM.saveOpportunityForm(opportunityFormState: opportunityFormState) == true {
                        let selectedStatus = opportunityFormState.selectedOpportunityStatus == "" ? "In Progress" : opportunityFormState.selectedOpportunityStatus
                        savedCommunityServiceCards.append(CommunityServiceCard(id: savedCommunityServiceCards.count + 1, name: opportunityFormState.opportunityName, description: opportunityFormState.opportunityDescription,
                                                                               status: selectedStatus, number: opportunityFormState.communityServiceHours))
                        
                        opportunityFormState.opportunityName = ""
                        opportunityFormState.opportunityDescription = ""
                        opportunityFormState.selectedOpportunityStatus = ""
                        opportunityFormState.communityServiceHours = ""
                        
                        
                    }
                    
                    fieldFocus = nil
                    
                }, label: {
                    Text("Add")
                        .frame(maxWidth: 400, maxHeight: 40)
                        .cornerRadius(6)
                    //                            .padding()
                    
                }).buttonStyle(.borderedProminent)
                    .tint(.blue)
                
                
                Section("Community Service") {
                    List {
                        ForEach(savedCommunityServiceCards.indices, id: \.self) { index in
                            Section {
                                Text("\(savedCommunityServiceCards[index].description)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                //                                  Text("\(savedCommunityServiceCards[index].status)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                Text("\(savedCommunityServiceCards[index].number)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                Picker("Opportunity Status", selection: $savedCommunityServiceCards[index].status) {
                                    //                        Text("").tag("")
                                    ForEach(opportunityStatusValues, id: \.self) {
                                        Text($0)
                                    }
                                    .pickerStyle(.wheel)
                                    //                        .font(.system(size: 15, design: .default))
                                    
                                }.font(.system(size: 15, design: .default))
                                    .foregroundColor(Color.gray)
                                //                                      .focused($fieldFocus, equals: .opportunityStatus)
                                    .textContentType(.givenName)
                                    .submitLabel(.next)
                                    .onChange(of: pickerValues[0]) {
                                        
                                        savedCommunityServiceCards[0].status = pickerValues[0]
                                        self.saveOpportunityStatus = opportunityStatus
                                    }
                                    .onAppear {
                                        self.opportunityStatus = saveOpportunityStatus
                                    }
                            } header: {
                                Text("\(savedCommunityServiceCards[index].name)").foregroundColor(Color.blue)
                                    .font(.system(size: 22))
                                
                            }
                        }.onDelete(perform: { indexSet in
                            savedCommunityServiceCards.remove(atOffsets: indexSet)
                        })
                    }
                }.textCase(nil).font(.system(size: 26)).fontWeight(.semibold)
                
            }.navigationTitle("Community Service").navigationBarItems(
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
    CommunityServiceForm()
}

struct CommunityServiceCard: Identifiable, Codable {
    var id: Int
    var name: String
    var description: String
    var status: String
    var number: String
    
    init(id: Int, name: String, description: String, status: String, number: String) {
        self.id = id
        self.name = name
        self.description = description
        self.status = status
        self.number = number
    }
}

enum CommunityServiceCardKeys: CodingKey {
    case id
    case name
    case description
    case status
    case number
}
