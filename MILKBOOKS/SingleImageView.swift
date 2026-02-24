//
//  SingleImageView.swift
//  MILKBOOKS
//
//

import SwiftUI

struct SingleImageView: View {
    
    let singleImage: SingleImage
    
    var body: some View {
        
        VStack {
            
            if singleImage.thumbnail != nil, singleImage.largeImage != nil {
                Text("All resizing on this image was successful!")
            } else {
                Text("There was at least one error resizing this image")
            }
            
            if let thumbnail = singleImage.thumbnail {
                Image(uiImage: thumbnail)
            } else {
                Text("There was an error resizing this selected image to a thumbnail")
            }
            
            if let largeImage = singleImage.largeImage {
                Image(uiImage: largeImage)
            } else {
                Text("There was an error resizing this selected image to a larger image")
            }
        }
        
    }
}
