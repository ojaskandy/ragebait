import Photos
import UIKit

class PhotosManager {
    enum PhotosError: Error {
        case noPhotosAccess
        case noScreenshotsFound
        case fetchFailed
    }

    static func requestAccess() async -> Bool {
        await PHPhotoLibrary.requestAuthorization(for: .readWrite) == .authorized
    }

    static func fetchLatestScreenshot() async throws -> UIImage {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        guard status == .authorized else {
            throw PhotosError.noPhotosAccess
        }

        let fetchOptions = PHFetchOptions()
        fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        fetchOptions.predicate = NSPredicate(
            format: "(mediaSubtype & %d) != 0",
            PHAssetMediaSubtype.photoScreenshot.rawValue
        )
        fetchOptions.fetchLimit = 1

        let screenshots = PHAsset.fetchAssets(with: .image, options: fetchOptions)

        guard let screenshot = screenshots.firstObject else {
            throw PhotosError.noScreenshotsFound
        }

        return try await fetchImage(for: screenshot)
    }

    private static func fetchImage(for asset: PHAsset) async throws -> UIImage {
        let options = PHImageRequestOptions()
        options.version = .current
        options.deliveryMode = .highQualityFormat
        options.isSynchronous = false
        options.isNetworkAccessAllowed = true

        return try await withCheckedThrowingContinuation { continuation in
            PHImageManager.default().requestImage(
                for: asset,
                targetSize: PHImageManagerMaximumSize,
                contentMode: .aspectFit,
                options: options
            ) { image, info in
                if let error = info?[PHImageErrorKey] as? Error {
                    continuation.resume(throwing: error)
                } else if let image = image {
                    continuation.resume(returning: image)
                } else {
                    continuation.resume(throwing: PhotosError.fetchFailed)
                }
            }
        }
    }
}
