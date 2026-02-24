//
//  ImageHelper.swift
//  MILKBOOKS
//
//
import SwiftUI


// KingFisher is also a great pod for this but I think its use of UIGraphicsBeginImageContext was outdated following iOS 17
// I had to fork the KingFisher repo at our old company and
// change the cocoa pod reference becuase of an issue related to
// UIGraphicsBeginImageContext https://github.com/facebook/react-native/issues/42298

// so UIGraphicsImageRenderer seems safer than a third party, at least KingFisher

func resizeImage(_ image: UIImage, maxDimension: CGFloat) -> UIImage? {
        let aspectRatio = image.size.width / image.size.height

        // TEST ERRORS
//        if maxDimension == AppConstants.thumbnailDimension {
//            return nil
//        }
//    
//        if maxDimension == AppConstants.largeSizeDimension {
//            return nil
//        }
        
        var newSize: CGSize
        if aspectRatio > 1 {
            // Landscape
            newSize = CGSize(width: maxDimension, height: maxDimension / aspectRatio)
        } else {
            // Portrait
            newSize = CGSize(width: maxDimension * aspectRatio, height: maxDimension)
        }

        let renderer = UIGraphicsImageRenderer(size: newSize)
        return renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }

