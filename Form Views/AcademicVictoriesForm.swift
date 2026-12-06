//
//  AcademicVictoriesForm.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/29/23.
//

import SwiftUI

struct Punishment: Identifiable {
    let id = UUID()
    let message: String
}

class academicFormViewModel: ObservableObject {
    @Published var punishments = [Punishment]()
    func saveAcademicForm(academicFormState: AcademicFormState) -> Bool {
        if (validate(viewState: academicFormState)) {
            return true
        }
        return false
    }
    private func validate(viewState: AcademicFormState) -> Bool {
        
        punishments.removeAll()
        
        if viewState.accomplishmentName.isEmpty {
            punishments.append(Punishment(message: "Victory Name Required!"))
        }
        
        if viewState.accomplishmentInfo.isEmpty {
            punishments.append(Punishment(message: "Victory Description Required!"))
        }
        
        //        if viewState.selectedAccomplishmentStatus.isEmpty {
        //            punishments.append(Punishment(message: "Victory Status Required!"))
        //        }
        
        return punishments.count == 0
    }
}

struct AcademicFormState {
    var accomplishmentName: String = ""
    var accomplishmentInfo: String = ""
    var selectedAccomplishmentStatus: String = ""
}

struct AcademicVictoriesForm: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var isShowingPortal: Bool = false
    @State private var anmiatedGradient: Bool = false
    private let startColor: Color = .blue
    private let endColor: Color = .green
    enum FocusedField {
        case accomplishmentName, accomplishmentInfo, accomplishmentStatus
    }
    
    
    @State var showingDetail = false
    @State private var accomplishmentName = ""
    @State private var accomplishmentInfo = ""
    @State private var accomplishmentStatus = ""
    @State private var messages: [String] = []
    @State private var pickerValues: [String] = ["", ""]
    @State private var academicFormState = AcademicFormState()
    @AppStorage("AccomplishmentNameKey") var saveAccomplishmentName = ""
    @AppStorage("AccomplishmentInfoKey") var saveAccomplishmentInfo = ""
    @AppStorage("AccomplishmentStatusKey") var saveAccomplishmentStatus = ""
    
    @AppStorage("EditAccomplishmentNameKey") var editAccomplishmentName = ""
    @AppStorage("EditAccomplishmentInfoKey") var editAccomplishmentInfo = ""
    @AppStorage("EditAccomplishmentStatusKey") var editAccomplishmentStatus = ""
    
    @FocusState private var fieldFocus: FocusedField?
    //@State private var myDataSource = [["String1", "22222222", "Completed"]]
    //@StateObject var service = Service()
    @ObservedObject private var academicFormVM = academicFormViewModel()
    
    
    @AppStorage("saved_cards") var savedCards : [Card] = []
    @AppStorage("saved_card_clicked") var savedCardClicked = ""
    
    @State private var accomplishemntStatusValues = ["In Progress", "Completed"]
    @State private var selectedAccomplishmentStatus = "Completed"
    
    @EnvironmentObject var editForm: EditFormInformation
    
    var body: some View {
        NavigationView {
            Form {
                
                
                Section() {
                    TextField("Victory Name", text: $academicFormState.accomplishmentName)
                        .focused($fieldFocus, equals: .accomplishmentName)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: accomplishmentName) {
                            self.saveAccomplishmentName = accomplishmentName
                        }
                        .onAppear {
                            self.accomplishmentName = saveAccomplishmentName
                        }
                        .font(.system(size: 15, design: .default))
                    TextField("Victory Description", text: $academicFormState.accomplishmentInfo)
                        .focused($fieldFocus, equals: .accomplishmentInfo)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: accomplishmentInfo) {
                            self.saveAccomplishmentInfo = accomplishmentInfo
                        }
                        .onAppear {
                            self.accomplishmentInfo = saveAccomplishmentInfo
                        }
                        .font(.system(size: 15, design: .default))
                    
                    Picker("Victory Status", selection: $academicFormState.selectedAccomplishmentStatus) {
                        //                        Text("").tag("")
                        ForEach(accomplishemntStatusValues, id: \.self) {
                            Text($0)
                        }
                        .pickerStyle(.wheel)
                        //                        .font(.system(size: 15, design: .default))
                        
                    }.font(.system(size: 15, design: .default))
                        .foregroundColor(Color.gray)
                        .focused($fieldFocus, equals: .accomplishmentStatus)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: accomplishmentStatus) {
                            self.saveAccomplishmentStatus = accomplishmentStatus
                        }
                        .onAppear {
                            self.accomplishmentStatus = saveAccomplishmentStatus
                        }
                    
                    
                    
                    
                    ForEach(academicFormVM.punishments, id: \.id) {
                        punishment in
                        Text(punishment.message).foregroundColor(Color.red)
                    }
                    
                }
                
                
                
                Button(action: {
                    let selectedStatus = academicFormState.selectedAccomplishmentStatus == "" ? "In Progress" : academicFormState.selectedAccomplishmentStatus
                    if academicFormVM.saveAcademicForm(academicFormState: academicFormState) == true {
                        savedCards.append(Card(id: savedCards.count + 1, name: academicFormState.accomplishmentName, description: academicFormState.accomplishmentInfo, status: selectedStatus))
                        academicFormState.accomplishmentName = ""
                        academicFormState.accomplishmentInfo = ""
                        academicFormState.selectedAccomplishmentStatus = ""
                        
                    }
                    
                    fieldFocus = nil
                    
                }, label: {
                    Text("Add")
                        .frame(maxWidth: 400, maxHeight: 40)
                        .cornerRadius(6)
                    //                        .padding()
                }).buttonStyle(.borderedProminent)
                    .tint(.blue)
                   
                
                Section("Academic Victories") {
                    List {
                        ForEach(savedCards.indices, id: \.self) { index in
                            
                            Section {
                                Text("\(savedCards[index].description)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                //                                Text("\(savedCards[index].status)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular) .pickerStyle(.wheel)
                                
                                Picker("Victory Status", selection: $savedCards[index].status) {
                                    //                                    Text("").tag("")
                                    ForEach(accomplishemntStatusValues, id: \.self) {
                                        Text($0)
                                    }
                                    .pickerStyle(.wheel)
                                    //                        .font(.system(size: 15, design: .default))
                                    
                                }.font(.system(size: 15, design: .default))
                                    .foregroundColor(Color.gray)
                                    .textContentType(.givenName)
                                    .submitLabel(.next)
                                    .onChange(of: pickerValues[0]) {
                                        savedCards[0].status = pickerValues[0]
                                        self.saveAccomplishmentStatus = accomplishmentStatus
                                    }
                                    .onAppear {
                                        self.accomplishmentStatus = saveAccomplishmentStatus
                                    }
                                
                            } header: {
                                Button(action: {
                                    savedCardClicked = savedCards[index].status
                                    self.showingDetail.toggle()
                                    
                                }) {
                                    Text("\(savedCards[index].name)").foregroundColor(Color.blue)
                                        .font(.system(size: 22))
                                }
                                
                                //                                    EditAcademicVictoryForm()
                                
                                //                                    let editform = EditAcademicVictoryForm()
                                //                                    editform.saveAccomplishmentName2 = "\(card.status)"
                                
                                
                            }
                            //                            HStack {
                            //                                Text("\(card.name)")
                            //                                Text("\(card.description)")
                            //                                Text("\(card.status)")
                            //                            }
                        }.onDelete(perform: { indexSet in
                            savedCards.remove(atOffsets: indexSet)
                        })
                    }
                }.textCase(nil).font(.system(size: 26)).fontWeight(.semibold)
                
            }.navigationTitle("Academic Victory").navigationBarItems(
                trailing:
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark")
                    }
            )
            .navigationViewStyle(StackNavigationViewStyle())
        }.background(Color.blue).scrollContentBackground(.hidden)
    }
}

#Preview {
    AcademicVictoriesForm()
}


struct Card: Identifiable, Codable {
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

enum CardKeys: CodingKey{
    case id
    case name
    case description
    case status
}

class EditFormInformation: ObservableObject {
    @Published var name = ""
    @Published var description = ""
    @Published var status = ""
}

extension Array: RawRepresentable where Element: Codable {
    public init?(rawValue: String) {
        guard let data = rawValue.data(using: .utf8) else {
            return nil
        }
        do {
            let result = try JSONDecoder().decode([Element].self, from: data)
            print("Init from result: \(result)")
            self = result
        } catch {
            print("Error: \(error)")
            return nil
        }
    }
    
    public var rawValue: String {
        guard let data = try? JSONEncoder().encode(self),
              let result = String(data: data, encoding: .utf8)
        else {
            return "[]"
        }
        print("Returning \(result)")
        return result
    }
}
