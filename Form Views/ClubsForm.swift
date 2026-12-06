//
//  ClubsForm.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/29/23.
//

import SwiftUI

struct ClubsForm: View {
    
    struct Mistake: Identifiable {
        let id = UUID()
        let message: String
    }
    
    class clubFormViewModel: ObservableObject {
        
        @Published var mistakes = [Mistake]()
        
        func saveClubForm(clubFormState: ClubFormState) -> Bool  {
            if (validate(viewState: clubFormState)) {
                return true
            }
            return false
        }
        
        private func validate(viewState: ClubFormState) -> Bool {
            
            mistakes.removeAll()
            
            if viewState.clubName.isEmpty {
                mistakes.append(Mistake(message: "Club Name Required!"))
            }
            
            if viewState.clubDescription.isEmpty {
                mistakes.append(Mistake(message: "Club Description Required!"))
            }
            
            //            if viewState.selectedClubStatus.isEmpty {
            //                mistakes.append(Mistake(message: "Club Status Required!"))
            //            }
            
            return mistakes.count == 0
        }
    }
    
    struct ClubFormState {
        var clubName: String = ""
        var clubDescription: String = ""
        var selectedClubStatus: String = ""
    }
    
    
    enum FocusedField {
        case clubName, clubDescription, clubStatus
    }
    
    @State private var clubName = ""
    @State private var clubDescription = ""
    @State private var clubStatus = ""
    @State private var pickerValues: [String] = ["", ""]
    @Environment(\.presentationMode) var presentationMode
    @AppStorage("ClassNameKey") var saveClubName = ""
    @AppStorage("ClassDescriptionKey") var saveClubDescription = ""
    @AppStorage("ClassSignificanceKey") var saveClubStatus = ""
    @AppStorage("savedClubCards") var savedClubCards : [ClubCard] = []
    @FocusState private var fieldFocus: FocusedField?
    @State private var clubFormState = ClubFormState()
    @ObservedObject private var clubFormVM = clubFormViewModel()
    @State private var clubStatusValues = ["In Progress", "Completed"]
    @State private var selectedClubStatus = "Completed"
    
    
    var body: some View {
        NavigationView {
            
            Form {
                Section() {
                    TextField("Club Name", text: $clubFormState.clubName)
                        .focused($fieldFocus, equals: .clubName)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: clubName) {
                            self.saveClubName = clubName
                        }
                        .onAppear {
                            self.clubName = saveClubName
                        }
                        .font(.system(size: 15, design: .default))
                    
                    TextField("Club Description", text: $clubFormState.clubDescription)
                        .focused($fieldFocus, equals: .clubDescription)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: clubDescription) {
                            self.saveClubDescription = clubDescription
                        }
                        .onAppear {
                            self.clubDescription = saveClubDescription
                        }
                        .font(.system(size: 15, design: .default))
                    //                    TextField("Club Significance", text: $clubFormState.clubSignificance)
                    //                        .focused($fieldFocus, equals: .clubSignificance)
                    //                        .textContentType(.givenName)
                    //                        .submitLabel(.next)
                    //                        .onChange(of: clubSignificance) {
                    //                            self.saveClubSignificance = clubSignificance
                    //                        }
                    //                        .onAppear {
                    //                            self.clubSignificance = saveClubSignificance
                    //                        }
                    //                        .font(.system(size: 15, design: .default))
                    Picker("Club Status", selection: $clubFormState.selectedClubStatus) {
                        //                        Text("").tag("")
                        ForEach(clubStatusValues, id: \.self) {
                            Text($0)
                        }
                        .pickerStyle(.wheel)
                        //                        .font(.system(size: 15, design: .default))
                        
                    }.font(.system(size: 15, design: .default))
                        .foregroundColor(Color.gray)
                        .focused($fieldFocus, equals: .clubStatus)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: clubStatus) {
                            self.saveClubStatus = clubStatus
                        }
                        .onAppear {
                            self.clubStatus = saveClubStatus
                        }
                    ForEach(clubFormVM.mistakes, id: \.id) {
                        mistake in
                        Text(mistake.message).foregroundColor(Color.red)
                    }
                }
                
                
                Button(action: {
                    let selectedStatus = clubFormState.selectedClubStatus == "" ? "In Progress" : clubFormState.selectedClubStatus
                    if clubFormVM.saveClubForm(clubFormState: clubFormState) == true {
                        savedClubCards.append(ClubCard(id: savedClubCards.count + 1, name: clubFormState.clubName, description: clubFormState.clubDescription, status: selectedStatus))
                        
                        clubFormState.clubName = ""
                        clubFormState.clubDescription = ""
                        clubFormState.selectedClubStatus = ""
                    }
                    
                    fieldFocus = nil
                }, label: {
                    Text("Add")
                        .frame(maxWidth: 400, maxHeight: 40)
                        .cornerRadius(6)
                    //                            .padding()
                    
                }).buttonStyle(.borderedProminent)
                    .tint(.blue)
                
                
                Section("Clubs") {
                    List {
                        ForEach(savedClubCards.indices, id: \.self) { index in
                            Section {
                                Text("\(savedClubCards[index].description)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                //                                Text("\(savedClubCards[index].status)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                Picker("Club Status", selection: $savedClubCards[index].status) {
                                    //                        Text("").tag("")
                                    ForEach(clubStatusValues, id: \.self) {
                                        Text($0)
                                    }
                                    .pickerStyle(.wheel)
                                    //                        .font(.system(size: 15, design: .default))
                                    
                                }.font(.system(size: 15, design: .default))
                                    .foregroundColor(Color.gray)
                                //                                    .focused($fieldFocus, equals: .clubStatus)
                                    .textContentType(.givenName)
                                    .submitLabel(.next)
                                    .onChange(of: pickerValues[0]) {
                                        
                                        savedClubCards[0].status = pickerValues[0]
                                        self.saveClubStatus = clubStatus
                                    }
                                    .onAppear {
                                        self.clubStatus = saveClubStatus
                                    }
                            } header: {
                                Text("\(savedClubCards[index].name)").foregroundColor(Color.blue)
                                    .font(.system(size: 22))
                                
                            }
                        }.onDelete(perform: { indexSet in
                            savedClubCards.remove(atOffsets: indexSet)
                        })
                    }
                }.textCase(nil).font(.system(size: 26)).fontWeight(.semibold)
                
            }.navigationTitle("Club").navigationBarItems(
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
    ClubsForm()
}

struct ClubCard: Identifiable, Codable {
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

enum ClubCardKeys: CodingKey{
    case id
    case name
    case description
    case status
}


