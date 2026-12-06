//
//  ClassesForm.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/29/23.
//

import SwiftUI

struct BrokenRule: Identifiable {
    let id = UUID()
    let message: String
}

class classFormViewModel: ObservableObject {
    
    @Published var brokenRules = [BrokenRule]()
    
    func saveClassForm(classFormState: ClassFormState) -> Bool {
        if (validate(viewState: classFormState)) {
            return true
        }
        return false
    }
    
    private func validate(viewState: ClassFormState) -> Bool {
        
        brokenRules.removeAll()
        
        if viewState.className.isEmpty {
            brokenRules.append(BrokenRule(message: "Class Name Required!"))
        }
        
        if viewState.classDescription.isEmpty {
            brokenRules.append(BrokenRule(message: "Class Description Required!"))
        }
        //
        //        if viewState.selectedClassStatus.isEmpty {
        //            brokenRules.append(BrokenRule(message: "Class Status Required!"))
        //        }
        
        return brokenRules.count == 0
    }
}



struct ClassFormState {
    var className: String = ""
    var classDescription: String = ""
    var selectedClassStatus: String = ""
}

struct ClassesForm: View {
    @Environment(\.presentationMode) var presentationMode
    enum FocusedField {
        case className, classDescription, classStatus
    }
    @State private var className = ""
    @State private var pickerValues: [String] = ["", ""]
    @State private var classDescription = ""
    @State private var classStatus = ""
    @State private var classFormState = ClassFormState()
    @AppStorage("ClassNameKey") var saveClassName = ""
    @AppStorage("ClassDescriptionKey") var saveClassDescription = ""
    @AppStorage("ClassSignificanceKey") var saveClassStatus = ""
    @AppStorage("savedClassCards") var savedClassCards : [ClassCard] = []
    @FocusState private var fieldFocus: FocusedField?
    @ObservedObject private var classFormVM = classFormViewModel()
    @State private var classStatusValues = ["In Progress", "Completed"]
    @State private var selectedClassStatus = "Completed"
    
    
    var body: some View {
        
        NavigationView {
            
            Form {
                Section() {
                    TextField("Class Name", text: $classFormState.className)
                        .focused($fieldFocus, equals: .className)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: className) {
                            self.saveClassName = className
                        }
                        .onAppear {
                            self.className = saveClassName
                        }
                        .font(.system(size: 15, design: .default))
                    
                    TextField("Class Description", text: $classFormState.classDescription)
                        .focused($fieldFocus, equals: .classDescription)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: classDescription) {
                            self.saveClassDescription = classDescription
                        }
                        .onAppear {
                            self.classDescription = saveClassDescription
                        }
                        .font(.system(size: 15, design: .default))
                
                    
                    Picker("Class Status", selection: $classFormState.selectedClassStatus) {
                        //                        Text("").tag("")
                        ForEach(classStatusValues, id: \.self) {
                            Text($0)
                        }
                        .pickerStyle(.wheel)
                        //                        .font(.system(size: 15, design: .default))
                        
                    }.font(.system(size: 15, design: .default))
                        .foregroundColor(Color.gray)
                        .focused($fieldFocus, equals: .classStatus)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: classStatus) {
                            self.saveClassStatus = classStatus
                        }
                        .onAppear {
                            self.classStatus = saveClassStatus
                        }
                    ForEach(classFormVM.brokenRules, id: \.id) {
                        brokenRule in
                        Text(brokenRule.message).foregroundColor(Color.red)
                    }
                }
                
                Button(action: {
                    let selectedStatus = classFormState.selectedClassStatus == "" ? "In Progress" : classFormState.selectedClassStatus
                    if classFormVM.saveClassForm(classFormState: classFormState) == true {
                        savedClassCards.append(ClassCard(id: savedClassCards.count + 1, name: classFormState.className, description: classFormState.classDescription, status: selectedStatus))
                        classFormState.className = ""
                        classFormState.classDescription = ""
                        classFormState.selectedClassStatus = ""
                    }
                    
                    fieldFocus = nil
                }, label: {
                    Text("Add")
                        .frame(maxWidth: 400, maxHeight: 40)
                        .cornerRadius(6)
                    //                        .padding()
                    
                }).buttonStyle(.borderedProminent)
                    .tint(.blue)
                
                Section("Classes") {
                    List {
                        ForEach(savedClassCards.indices, id: \.self) { index in
                            
                            Section {
                                Text("\(savedClassCards[index].description)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                //                                  Text("\(savedClassCards[index].status)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                Picker("Class Status", selection: $savedClassCards[index].status) {
                                    //                                    Text("").tag("")
                                    ForEach(classStatusValues, id: \.self) {
                                        Text($0)
                                    }
                                    .pickerStyle(.wheel)
                                    //                        .font(.system(size: 15, design: .default))
                                    
                                }.font(.system(size: 15, design: .default))
                                    .foregroundColor(Color.gray)
                                    .textContentType(.givenName)
                                    .submitLabel(.next)
                                    .onChange(of: pickerValues[0]) {
                                        savedClassCards[0].status = pickerValues[0]
                                        self.saveClassStatus = classStatus
                                        
                                    }
                                    .onAppear {
                                        self.classStatus = saveClassStatus
                                    }
                            } header: {
                                Text("\(savedClassCards[index].name)").foregroundColor(Color.blue)
                                    .font(.system(size: 22))
                            }
                            //                              HStack {
                            //                                  Text("\(card.name)")
                            //                                  Text("\(card.description)")
                            //                                  Text("\(card.status)")
                            //                              }
                        }.onDelete(perform: { indexSet in
                            savedClassCards.remove(atOffsets: indexSet)
                        })
                    }
                }.textCase(nil).font(.system(size: 26)).fontWeight(.semibold)
                
            }.navigationTitle("Class")
                .navigationBarItems(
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
    ClassesForm()
}

struct ClassCard: Identifiable, Codable {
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

enum ClassCardKeys: CodingKey{
    case id
    case name
    case description
    case status
}

