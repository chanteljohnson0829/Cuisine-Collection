//
//  AddRecipeView.swift
//  CuisineCollection
//
//  Created by Chantel Johnson on 12/4/25.
//

import SwiftUI
import SwiftData

struct AddRecipeView: View {
    
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    @State private var selectedServings: Int = 1
    @State private var selectedCategory: Category = .breakfast
    @State private var selectedDifficulty: Difficulty = .easy
    
    @State private var ingredients: [String] = []
    @State private var instructions: [String] = []
    
    @State private var showAddIngredientView = false
    @State private var showAddInstructionsView = false
    
    @Binding var recipe: Recipe
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    FormTextField(label: "Title", value: .constant(""))
                    FormTextField(label: "Description", value: .constant(""))
                } header: {
                    Text("Recipe Information")
                }

                
                Section {
                    Picker(selection: $selectedCategory, content: {
                        ForEach(Category.allCases, id:\.self.rawValue) { category in
                            Text("\(category.rawValue)")
                                .textCase(.uppercase)
                                .tag(category)
                        }
                        
                    }, label: {
                        Text("Category")
                            .textCase(.uppercase)
                            .font(.subheadline)
                    })
                    
                    Picker(selection: $selectedDifficulty, content: {
                        ForEach(Difficulty.allCases, id:\.self.rawValue) { difficulty in
                            Text("\(difficulty)")
                                .textCase(.uppercase)
                                .tag(difficulty)
                        }
                        
                    }, label: {
                        Text("Difficulty")
                            .textCase(.uppercase)
                            .font(.subheadline)
                    })
                    
                    Picker(selection: $selectedServings, content: {
                        ForEach(1...10, id: \.self) { number in
                            Text("\(number)")
                        }
                    }, label: {
                        Text("Serving Size")
                            .textCase(.uppercase)
                            .font(.subheadline)
                    })
                } header: {
                    Text("Recipe Details")
                }
            
                Section {
                    
                    //Image Selector
                    FormTextField(label: "Prep Time (In Minutes)", value: .constant(""))
                        .keyboardType(.numberPad)
                    FormTextField(label: "Cook Time (In Minutes)", value: .constant(""))
                        .keyboardType(.numberPad)
                } header: {
                    Text("Recipe Time")
                }
                
                Section {
                    FormTextField(label: "Calories", value: .constant(""))
                    FormTextField(label: "Protein", value: .constant(""))
                    FormTextField(label: "Carbs", value: .constant(""))
                    FormTextField(label: "Fat", value: .constant(""))
                    FormTextField(label: "Sugar", value: .constant(""))
                } header: {
                    Text("Recipe Nutrition (In Grams)")
                }
                
                
                Section {
                    let rowTitle: String = ingredients.isEmpty ? "Please Add Ingredients" : "\(ingredients.count) Ingredients"
                    
                    NavigationLink (destination: AddRecipeListItem(items: $ingredients)) {
                        Text(rowTitle)
                    }
                    /*if ingredients.isEmpty {
                        Text("Please Add Ingredients")
                            .font(.subheadline)
                
                    } else {
                        ForEach(Array(ingredients.enumerated()), id: \.offset) { index, item in
                            HStack {
                               
                                
                                
                                Text(item)
                                    .font(.body)
                            }
                            
                        }
                    } */
                  
                    
                 
                } header: {
                    
                    Text("Ingredients")
                    
                   
                }
                
                
                Section {
                    if instructions.isEmpty {
                        Text("Please Add Instructions")
                            .font(.subheadline)
                    } else {
                        ForEach(Array(instructions.enumerated()), id: \.offset) { index, item in
                            HStack {
                                Text("\(index + 1).")
                                    .font(.body)
                                    .fontWeight(.bold)
                                
                                
                                Text(item)
                                    .font(.body)
                            }
                            .frame(height: 25)
                            }
                    }
                    
                } header: {
                    HStack {
                        Text("Instructions")
                         Spacer()
                        Button {
                            self.showAddInstructionsView = true
                        } label: {
                            Image(systemName: "plus")
                                .foregroundStyle(Color(.orange))
                        }
                    }
                    
                }
             
                
            }
            .listStyle(.grouped)
            .navigationTitle("Add New Recipe")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        //action
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundStyle(Color.orange)
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        saveRecipe()
                    } label: {
                        Text("Save")
                            .fontWeight(.semibold)
                            .foregroundStyle(Color(.black))
                    }
                 
                }
            }
        }
    }
    
    func saveRecipe() {
        
    }
}






#Preview {
    AddRecipeView(recipe: .constant(Recipe(name: "Baked Salmon", recipeDescription: "Delicious salmon seasoned to perfection", imageURL: "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=400", prepTime: 5, cookTime: 25, servings: 1, difficulty: .easy, category: .dinner, ingredients: ["Salmon", "Lemon", "Garlic Powder", "Onion Powder", "Smoked Paprika", "Seasoning Salt"], instructions: ["Take skin of salmon (optional)", "Season with listed seasonings.", "Squeeze lemon juice on salmon", "Bake at 350° for 25 minutes."], nutrition: Nutrition(calories: 60, protein: "5g", carbs: "0g", fat: "2g", sugar: "0g"))))
}


