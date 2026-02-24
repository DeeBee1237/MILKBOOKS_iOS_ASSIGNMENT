//
//  ContentView.swift
//  MILKBOOKS
//
//

import SwiftUI
import PhotosUI


struct ContentView: View {
        
    @State var selectedItems: [PhotosPickerItem] = []
    @StateObject var imageModel: ImageModel = ImageModel()
   
    var body: some View {
        
        VStack {
            
            PhotosPicker(selection: $selectedItems,
                         maxSelectionCount: AppConstants.uploadLimit,
                         matching: .images) {
                Text("Pick Photo")
            }
            
            ScrollView([.horizontal, .vertical]) {
                
                VStack {
                    
                    ForEach(imageModel.allImages, id:\.self) { image in
                        SingleImageView(singleImage: image)
                    }
                    
                    CustomErrorView(errorText: $imageModel.errorText)
                    
                }
                .padding()
                .onChange(of: selectedItems) {
                    
                    imageModel.processItems(selectedItems: selectedItems)
                    
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
