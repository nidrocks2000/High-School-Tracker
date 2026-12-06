////
////  ProfileView.swift
////  EasyPort3
////
////  Created by Nideesh Ramesh Rapaku on 12/28/23.
////
//
import SwiftUI
import Combine
//
struct ProfileView: View {
    enum FocusedField {
        case firstName, lastName, schoolName, graduationYear, age
    }
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var schoolName = ""
    @State private var graduationYear = Date()
    @State private var age = "0"
    @State private var number = Int()
    @AppStorage("FirstNameKey") var saveFirstNameText = ""
    @AppStorage("LastNameKey") var saveLastNameText = ""
    @AppStorage("SchoolNameKey") var saveSchoolNameText = ""
    @AppStorage("DateKey") var saveDate = ""
    @AppStorage("AgeKey") var saveAgeText = ""
    @FocusState private var isFocused: Bool
    @Environment(\.openURL) var openURL
    let date = Date()
    let dateFormatter = DateFormatter()
    
    @FocusState private var fieldFocus: FocusedField?
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .center, spacing: 20) {
                HeaderComponent()
                
                Text("Student Profile")
                    .fontWeight(.black)
                    .font(.largeTitle)
                    .foregroundColor(Color.blue)
                
                //                AppInfoView()
                
                VStack(alignment: .leading, spacing: 10) {
                    VStack {
                        HStack {
                            Text("Name").foregroundColor(Color.gray)
                            Spacer()
                            TextField("Name", text: $firstName)
                                .multilineTextAlignment(.trailing)
                            //                           .foregroundColor(Color.black)
                                .focused($isFocused)
                                .textContentType(.givenName)
                                .submitLabel(.next)
                                .onChange(of: firstName) {
                                    self.saveFirstNameText = firstName
                                }
                                .onAppear {
                                    self.firstName = saveFirstNameText
                                }
                                .font(.system(size: 15, design: .default))
                            
                        }
                        Divider()
                        HStack {
                            Text("School Name").foregroundColor(Color.gray)
                            Spacer()
                            TextField("School Name", text: $schoolName)
                                .multilineTextAlignment(.trailing)
                            //                           .foregroundColor(Color.gray)
                                .focused($isFocused)
                                .textContentType(.givenName)
                                .onChange(of: schoolName) {
                                    self.saveSchoolNameText = schoolName
                                }
                                .onAppear {
                                    self.schoolName = saveSchoolNameText
                                }
                                .submitLabel(.next)
                                .font(.system(size: 15, design: .default))
                        }
                        Divider()
                        HStack {
                            Text("Age").foregroundColor(Color.gray)
                            Spacer()
                            TextField("Age", text: $age)
                                .multilineTextAlignment(.trailing)
                                .keyboardType(.numberPad)
                                .onReceive(Just(age)) { newValue in
                                               let filtered = newValue.filter { "0123456789".contains($0) }
                                               if filtered != newValue {
                                                   self.age = filtered
                                               }
                                           }
                            //                                .foregroundColor(Color.gray)
                                .focused($fieldFocus, equals: .age)
                                .onChange(of: age) {
                                    self.saveAgeText = age
                                }
                                .onAppear {
                                    self.age = saveAgeText
                                }
                                .textContentType(.dateTime)
                                .font(.system(size: 15, design: .default))
                                .focused($isFocused)
                        }
                        Divider()
                    }.onTapGesture {
                        isFocused = false
                    }
                    VStack {
                        HStack {
                            Text("Grad Year").foregroundColor(Color.gray)
                            Spacer()
                            DatePicker("", selection: $graduationYear, displayedComponents: .date)
                                .multilineTextAlignment(.trailing)
                            //                           .foregroundColor(Color.blue).fontWeight(.semibold)
                            //.focused($fieldFocus, equals: .graduationYear)
                                .onChange(of: graduationYear) {
                                    self.saveDate = dateFormatter.string(from: graduationYear)
                                }
                                .onAppear {
                                    dateFormatter.dateFormat = "dd/MM/yyyy"
                                    self.graduationYear = dateFormatter.date(from: saveDate) ?? Date()
                                }
                                .submitLabel(.next)
                                .font(.system(size: 15, design: .default))
                        }
                        Divider()
                    }
                    
                }
                Spacer(minLength: 10)
            }
            .frame(minWidth: 0, maxWidth: .infinity)
            .padding(.top, 15)
            .padding(.bottom, 25)
            .padding(.horizontal, 25)
        }
        
    }
}
