//
//  GradesGPAForm.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/29/23.
//

import SwiftUI

struct Error: Identifiable {
    let id = UUID()
    let message: String
}

class gradesGPAFormViewModel: ObservableObject {
    
    @Published var errors = [Error]()
    
    func saveGradesGPAForm(gradesGPAFormState: GradesGPAFormState) -> Bool {
        if (validate(viewState: gradesGPAFormState)) {
            return true
        }
        return false
    }
    
    private func validate(viewState: GradesGPAFormState) -> Bool {
        
        errors.removeAll()
        
        if viewState.classGrade.isEmpty {
            errors.append(Error(message: "Overall Class Grade Required!"))
        }
        
        if viewState.weightedGPA.isEmpty {
            errors.append(Error(message: "Weighted GPA Required!"))
        }
        
        if viewState.unweightedGPA.isEmpty {
            errors.append(Error(message: "Unweighted GPA Required!"))
        }
        
        //        if viewState.selectedGradesGPAStatus.isEmpty {
        //            errors.append(Error(message: "Grades and GPA Status Required!"))
        //        }
        
        return errors.count == 0
    }
}

struct GradesGPAFormState {
    var classGrade: String = ""
    var unweightedGPA: String = ""
    var weightedGPA: String = ""
    var selectedGradesGPAStatus: String = ""
}

struct GradesGPAForm: View {
    @Environment(\.presentationMode) var presentationMode
    enum FocusedField {
        case classGrade, weightedGPA, unweightedGPA, gradesGPAStatus
    }
    @State private var classGrade = ""
    @State private var weightedGPA = ""
    @State private var unweightedGPA = ""
    @State private var gradesGPAStatus = ""
    @State private var pickerValues: [String] = ["", ""]
    @AppStorage("classGradeKey") var saveClassGrade = ""
    @AppStorage("weightedGPAKey") var saveweightedGPAKey = ""
    @AppStorage("unweightedGPAKey") var saveunweightedGPAKey = ""
    @AppStorage("saveGradesGPAKey") var saveGradesGPAStatus = ""
    @AppStorage("savedGradesGPACards") var savedGradesGPACards: [GradesGPACard] = []
    @FocusState private var fieldFocus: FocusedField?
    @State private var gradesGPAFormState = GradesGPAFormState()
    @ObservedObject private var gradesGPAFormVM = gradesGPAFormViewModel()
    @State private var saveClassGrades = ["Select", "A", "B", "C", "D", "F"]
    @State private var gradesGPAStatusValues = ["In Progress", "Completed"]
    @State private var selectedGradesGPAStatus = "Completed"
    @State private var selectedClassGrade = "Select"
    
    
    var body: some View {
        NavigationView {
            Form {
                Section() {
                    TextField("Overall Class Grade (Letter Grade)", text: $gradesGPAFormState.classGrade)
                        .focused($fieldFocus, equals: .classGrade)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: classGrade) {
                            self.saveClassGrade = classGrade
                        }
                        .onAppear {
                            self.classGrade = saveClassGrade
                        }
                        .font(.system(size: 15, design: .default))
                    
                    TextField("Unweighted GPA (District GPA)", text: $gradesGPAFormState.unweightedGPA)
                        .focused($fieldFocus, equals: .unweightedGPA)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: unweightedGPA) {
                            self.saveunweightedGPAKey = unweightedGPA
                        }
                        .onAppear {
                            self.unweightedGPA = saveunweightedGPAKey
                        }
                        .font(.system(size: 15, design: .default))
                    
                    TextField("Weighted GPA (State GPA)", text: $gradesGPAFormState.weightedGPA)
                        .focused($fieldFocus, equals: .weightedGPA)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: weightedGPA) {
                            self.saveweightedGPAKey = weightedGPA
                        }
                        .onAppear {
                            self.weightedGPA = saveweightedGPAKey
                        }
                        .font(.system(size: 15, design: .default))
                    Picker("Grades/GPA Status", selection: $gradesGPAFormState.selectedGradesGPAStatus) {
                        //                        Text("").tag("")
                        ForEach(gradesGPAStatusValues, id: \.self) {
                            Text($0)
                        }
                        .pickerStyle(.wheel)
                        //                        .font(.system(size: 15, design: .default))
                        
                    }.font(.system(size: 15, design: .default))
                        .foregroundColor(Color.gray)
                        .focused($fieldFocus, equals: .gradesGPAStatus)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: gradesGPAStatus) {
                            self.saveGradesGPAStatus = gradesGPAStatus
                        }
                        .onAppear {
                            self.gradesGPAStatus = saveGradesGPAStatus
                        }
                    ForEach(gradesGPAFormVM.errors, id: \.id) {
                        error in
                        Text(error.message).foregroundColor(Color.red)
                    }
                }
                
                Button(action: {
                    let selectedStatus = gradesGPAFormState.selectedGradesGPAStatus == "" ? "In Progress" : gradesGPAFormState.selectedGradesGPAStatus
                    if gradesGPAFormVM.saveGradesGPAForm(gradesGPAFormState: gradesGPAFormState) == true {
                        savedGradesGPACards.append(GradesGPACard(id: savedGradesGPACards.count + 1, classGrade: gradesGPAFormState.classGrade, weightedGPA: gradesGPAFormState.weightedGPA, unweightedGPA: gradesGPAFormState.unweightedGPA, gradesGPAStatus: selectedStatus))
                        
                        gradesGPAFormState.classGrade = ""
                        gradesGPAFormState.weightedGPA = ""
                        gradesGPAFormState.unweightedGPA = ""
                        gradesGPAFormState.selectedGradesGPAStatus = ""
                        
                        
                    }
                    
                    fieldFocus = nil
                }, label: {
                    Text("Add")
                        .frame(maxWidth: 400, maxHeight: 40)
                        .cornerRadius(6)
                    //                        .padding()
                    
                }).buttonStyle(.borderedProminent)
                    .tint(.blue)
                
                
                Section("Grades and GPA") {
                    List {
                        ForEach(savedGradesGPACards.indices, id: \.self) { index in
                            Section {
                                Text("\(savedGradesGPACards[index].unweightedGPA)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                Text("\(savedGradesGPACards[index].weightedGPA)").font(.system(size: 16)).foregroundColor(Color.gray).fontWeight(.regular)
                                Picker("Grades/GPA Status", selection: $savedGradesGPACards[index].gradesGPAStatus) {
                                    //                        Text("").tag("")
                                    ForEach(gradesGPAStatusValues, id: \.self) {
                                        Text($0)
                                    }
                                    .pickerStyle(.wheel)
                                    //                        .font(.system(size: 15, design: .default))
                                    
                                }.font(.system(size: 15, design: .default))
                                    .foregroundColor(Color.gray)
                                //                                    .focused($fieldFocus, equals: .gradesGPAStatus)
                                    .textContentType(.givenName)
                                    .submitLabel(.next)
                                    .onChange(of: pickerValues[0]) {
                                        savedGradesGPACards[0].gradesGPAStatus = pickerValues[0]
                                        self.saveGradesGPAStatus = gradesGPAStatus
                                    }
                                    .onAppear {
                                        self.gradesGPAStatus = saveGradesGPAStatus
                                    }
                            } header: {
                                Text("\(savedGradesGPACards[index].classGrade)").foregroundColor(Color.blue)
                                    .font(.system(size: 22))
                                
                                
                            }
                            
                        }.onDelete(perform: { indexSet in
                            savedGradesGPACards.remove(atOffsets: indexSet)
                        })
                    }
                }.textCase(nil).font(.system(size: 26)).fontWeight(.semibold)
                
            }.navigationTitle("Grades/GPA").navigationBarItems(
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
    GradesGPAForm()
}

struct GradesGPACard: Identifiable, Codable {
    var id: Int
    var classGrade: String
    var weightedGPA: String
    var unweightedGPA: String
    var gradesGPAStatus: String
    
    init(id: Int, classGrade: String, weightedGPA: String, unweightedGPA: String, gradesGPAStatus: String) {
        self.id = id
        self.classGrade = classGrade
        self.weightedGPA = weightedGPA
        self.unweightedGPA = unweightedGPA
        self.gradesGPAStatus = gradesGPAStatus
    }
}

enum GradesGPACardKeys: CodingKey {
    case id
    case classGrade
    case weightedGPA
    case unweightedGPA
    case gradesGPAStatus
}

