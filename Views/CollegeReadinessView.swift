//
//  CollegeReadinessView.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 3/13/24.
//

import SwiftUI


struct BrokenLaws3: Identifiable {
    let id = UUID()
    let message: String
}

class cardsStatusFormViewModel: ObservableObject {
    @AppStorage("saved_cards") var savedCards : [Card] = []
    @AppStorage("savedClassCards") var savedClassCards : [ClassCard] = []
    @AppStorage("savedGradesGPACards") var savedGradesGPACards: [GradesGPACard] = []
    @AppStorage("savedClubCards") var savedClubCards : [ClubCard] = []
    @AppStorage("savedSportCards") var savedSportCards : [SportCard] = []
    @AppStorage("savedCommunityServiceCards") var savedCommunityServiceCards: [CommunityServiceCard] = []
    @AppStorage("avChartData") var avChartData : Int = 0
    func isAcademicFormInProgress() -> Bool {
        if savedCards.count <= 0 {
            return true
        }
        for card in savedCards {
            if card.status == "In Progress" {
                return true
            }
        }
        return false
    }
    
    func isClassFormInProgress() -> Bool {
        if savedClassCards.count <= 0 {
            return true
        }
        for card in savedClassCards {
            if card.status == "In Progress" {
                return true
            }
        }
        return false
    }
    
    func isGradesGPAFormInProgress() -> Bool {
        if savedGradesGPACards.count <= 0 {
            return true
        }
        for card in savedGradesGPACards {
            if card.gradesGPAStatus == "In Progress" {
                return true
            }
        }
        return false
    }
    
    func isClubFormInProgress() -> Bool {
        if savedClubCards.count <= 0 {
            return true
        }
        for card in savedClubCards {
            if card.status == "In Progress" {
                return true
            }
        }
        return false
    }
    
    func isSportFormInProgress() -> Bool {
        if savedSportCards.count <= 0 {
            return true
        }
        for card in savedSportCards {
            if card.status == "In Progress" {
                return true
            }
        }
        return false
    }
    
    func isCommunityServiceFormInProgress() -> Bool {
        if savedCommunityServiceCards.count <= 0 {
            return true
        }
        for card in savedCommunityServiceCards {
            if card.status == "In Progress" {
                return true
            }
        }
        return false
    }
}

struct CollegeReadinessView: View {

    @ObservedObject private var cardStatusFormVM = cardsStatusFormViewModel()
    
    @ViewBuilder
    var body: some View {
        NavigationView {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .center, spacing: 20) {
                    HeaderComponent()
                    
                    Text("College Readiness Form")
                        .fontWeight(.black)
                        .font(.largeTitle)
                        .foregroundColor(Color.blue)
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    VStack {
                        HStack {
                            Text("Academic Victories").foregroundColor(Color.gray)
                            Spacer()
                            
                            if cardStatusFormVM.isAcademicFormInProgress() == true {
                                Text("In Progress")
                            } else {
                                Text("Completed")
                            }
                            

                        }
                        Divider()
                    }
                    
                    VStack {
                        HStack {
                            Text("Class").foregroundColor(Color.gray)
                            Spacer()
                            
                            if cardStatusFormVM.isClassFormInProgress() == true {
                                Text("In Progress")
                            } else {
                                Text("Completed")
                            }

                        }
                        Divider()
                    }
                    
                    VStack {
                        HStack {
                            Text("Grades/GPA").foregroundColor(Color.gray)
                            Spacer()
                            
                            if cardStatusFormVM.isGradesGPAFormInProgress() == true {
                                Text("In Progress")
                            } else {
                                Text("Completed")
                            }
                            

                        }
                        Divider()
                    }
                    
                    VStack {
                        HStack {
                            Text("Clubs").foregroundColor(Color.gray)
                            Spacer()
                            
                            if cardStatusFormVM.isClubFormInProgress() == true {
                                Text("In Progress")
                            } else {
                                Text("Completed")
                            }

                        }
                        Divider()
                    }
                    
                    VStack {
                        HStack {
                            Text("Sports").foregroundColor(Color.gray)
                            Spacer()
                            
                            if cardStatusFormVM.isSportFormInProgress() == true {
                                Text("In Progress")
                            } else {
                                Text("Completed")
                            }
                            

                        }
                        Divider()
                    }

                    VStack {
                        HStack {
                            Text("Community Service").foregroundColor(Color.gray)
                            Spacer()
                            
                            if cardStatusFormVM.isCommunityServiceFormInProgress() == true {
                                Text("In Progress")
                            } else {
                                Text("Completed")
                            }

                        }
                        Divider()
                    }
 
                    NavigationLink(destination: ChartView()) {
                        Text("College Readiness Progress Chart").font(.system(size: 15, design: .default)).foregroundColor(Color.white)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.blue)
                }
                .frame(minWidth: 0, maxWidth: .infinity)
                .padding(.top, 15)
                .padding(.bottom, 25)
                .padding(.horizontal, 25)
            }
        }
    }
}

