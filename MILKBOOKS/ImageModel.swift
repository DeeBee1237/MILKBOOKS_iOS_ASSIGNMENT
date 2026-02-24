//
//  ImageModel.swift
//  MILKBOOKS
//
//

import Foundation
import SwiftUI
import PhotosUI

class ImageModel : ObservableObject {
    
    @Published var allImages: [SingleImage] = []
    @Published var errorText: String?
    
    func processItems(selectedItems: [PhotosPickerItem]) {
        
        self.allImages = []
        self.errorText = nil
        
        for item in selectedItems {
            
            item.loadTransferable(type: Data.self) { [weak self] result in
                
                guard let self else { return }
                
                switch result {
                    
                case .success(let imageData):
                    
                    guard let imageData, let originalImage = UIImage(data: imageData) else {
                        DispatchQueue.main.async {
                            self.errorText = "No supported content type found; error obtaining image data"
                        }
                        return
                    }
                    
                    let resizedLarge = resizeImage(originalImage, maxDimension: AppConstants.largeSizeDimension)
                    
                    let resizedThumbnail = resizeImage(originalImage, maxDimension: AppConstants.thumbnailDimension)
                    
                    DispatchQueue.main.async {
                        self.allImages.append(SingleImage(thumbnail: resizedThumbnail, largeImage: resizedLarge))
                    }
                    
                case .failure(let error):
                    DispatchQueue.main.async {
                        self.errorText = error.localizedDescription
                    }
                }
            }
        }
    }
    
}
