//
//  EditAcademicVictoryForm.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 5/29/24.
//

import SwiftUI

struct Error2: Identifiable {
    let id = UUID()
    let message: String
}

class academicFormViewModel2: ObservableObject {
    @Published var errors2 = [Error2]()
    func saveAcademicForm2(academicFormState: AcademicFormState2) -> Bool {
        if (validate(viewState: academicFormState)) {
            return true
        }
        return false
    }
    private func validate(viewState: AcademicFormState2) -> Bool {
        
        errors2.removeAll()
        
        if viewState.accomplishmentName2.isEmpty {
            errors2.append(Error2(message: "Victory Name Required!"))
        }
        
        if viewState.accomplishmentInfo2.isEmpty {
            errors2.append(Error2(message: "Victory Description Required!"))
        }
        
        if viewState.selectedAccomplishmentStatus2.isEmpty {
            errors2.append(Error2(message: "Victory Status Required!"))
        }
        
        return errors2.count == 0
    }
}

struct AcademicFormState2 {
    var accomplishmentName2: String = ""
    var accomplishmentInfo2: String = ""
    var accomplishmentStatus2: String = ""
    var selectedAccomplishmentStatus2: String = ""
}

enum FocusedField2 {
    case accomplishmentName2, accomplishmentInfo2, accomplishmentStatus2
}


struct EditAcademicVictoryForm: View {
    let form: String
    @Environment(\.presentationMode) var presentationMode
    @State private var accomplishmentName2 = ""
    @State private var accomplishmentInfo2 = ""
    @State private var accomplishmentStatus2 = ""
    @AppStorage("AccomplishmentNameKey") var saveAccomplishmentName2 = ""
    @AppStorage("AccomplishmentInfoKey") var saveAccomplishmentInfo2 = ""
    @AppStorage("AccomplishmentStatusKey") var saveAccomplishmentStatus2 = ""
    @State private var academicFormState2 = AcademicFormState2()
    @AppStorage("saved_cards") var savedCards : [Card] = []
    @AppStorage("saved_card_clicked") var savedCardClicked = ""
    
    @FocusState private var fieldFocus: FocusedField2?
    //    @ObservedObject private var academicFormVM2 = academicFormViewModel()
    @State private var accomplishemntStatusValues = ["Completed", "In Progress"]
    @State private var selectedAccomplishmentStatus = "Completed"
    @ObservedObject private var academicFormVM2 = academicFormViewModel2()
    
    @EnvironmentObject var editForm: EditFormInformation
    
    @State private var carddescription = ""
    @State private var cardname = ""
    
    var body: some View {
//        ForEach(savedCards) { card in
//            if savedCardClicked == card.name {
//                self.academicFormState2.accomplishmentInfo2 = card.description
//                accomplishmentInfo2 = card.description
//                accomplishmentStatus2 = card.status
//            }
//        }
        
        NavigationView {
            Form {
                Section() {
                    
                    TextField("Victory Description", text: $academicFormState2.accomplishmentInfo2)
                        .focused($fieldFocus, equals: .accomplishmentInfo2)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: accomplishmentInfo2) {
                            self.saveAccomplishmentInfo2 = accomplishmentInfo2
                        }
                        .onAppear {
                            self.accomplishmentInfo2 = saveAccomplishmentInfo2
                        }
                        .font(.system(size: 15, design: .default))
                    
                    Picker("Victory Status", selection: $academicFormState2.selectedAccomplishmentStatus2) {
                        Text("").tag("")
                        ForEach(accomplishemntStatusValues, id: \.self) {
                            Text($0)
                        }
                        .pickerStyle(.wheel)
//                        .font(.system(size: 15, design: .default))
                                               
                    }.font(.system(size: 15, design: .default))
                        .foregroundColor(Color.gray)
                        .focused($fieldFocus, equals: .accomplishmentStatus2)
                        .textContentType(.givenName)
                        .submitLabel(.next)
                        .onChange(of: accomplishmentStatus2) {
                            self.saveAccomplishmentStatus2 = accomplishmentStatus2
                        }
                        .onAppear {
                            self.accomplishmentStatus2 = saveAccomplishmentStatus2
                        }
                    
                    ForEach(academicFormVM2.errors2, id: \.id) {
                        error2 in
                        Text(error2.message).foregroundColor(Color.red)
                    }
                    Button(action:  {
                        //editForm.name = 
                    }, label: {
                        Text("Edit")
                            .frame(maxWidth: 400, maxHeight: 30)
                            .cornerRadius(6)
    //                        .padding()
                    }).buttonStyle(.borderedProminent)
                        .tint(.teal)
   
                }.navigationTitle("Edit Academic Victory")
            }
        }
    }
    
}

#Preview {
    EditAcademicVictoryForm(form: "")
}


