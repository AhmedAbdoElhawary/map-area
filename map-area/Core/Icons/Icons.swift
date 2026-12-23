import SwiftUI

final class Images {

    private init() {}

    static let syBack = "chevron.backward"
    static let syForward = "chevron.forward"
    static let syClose = "xmark"

    static let syClear = "xmark.circle.fill"
    static let syDone = "checkmark"
    static let syAdd = "plus"
    static let syRemove = "minus"
    static let syUndo = "arrow.uturn.backward"
    static let syShare = "square.and.arrow.up"

    static let sySearch = "magnifyingglass"
    static let syRecent = "clock"
    static let syWarning = "exclamationmark.triangle"
    static let syLock = "lock"

    static let sySidebar = "sidebar.left"
    static let syMap = "map"
    static let syProjects = "folder"
    static let sySettings = "slider.horizontal.3"

    static let syMapStyle = "square.2.layers.3d"
    static let syLocate = "scope"
    static let syLocation = "location"
    static let syAddress = "mappin"

    static let sySod = "leaf"
    static let syQuote = "doc.text"
    static let syQuoteReady = "doc"
    /// ------------------ Images ---------------------------------
    static let imgEmptyProjects = "emptyProjects"
    
}

extension Image {

    static let back = UImage(image: .back)
    static let forward = UImage(image: .forward)
    static let close = UImage(image: .close)

    static let clear = UImage(image: .clear)
    static let done = UImage(image: .done)
    static let add = UImage(image: .plus)
    static let remove = UImage(image: .minus)
    static let undo = UImage(image: .undo)
    static let share = UImage(image: .share)

    static let search = UImage(image: .search)
    static let recent = UImage(image: .recent)
    static let warning = UImage(image: .warning)
    static let lock = UImage(image: .lock)

    static let sidebar = UImage(image: .sidebar)
    static let map = UImage(image: .map)
    static let projects = UImage(image: .projects)
    static let settings = UImage(image: .settings)

    static let mapStyle = UImage(image: .mapStyle)
    static let locate = UImage(image: .locate)
    static let location = UImage(image: .location)
    static let address = UImage(image: .address)

    static let corner = UImage(image: .corner)
    static let stake = UImage(image: .stake, size: 22)
    static let cutout = UImage(image: .cutout)
    static let sod = UImage(image: .sod)
    static let mulch = UImage(image: .mulch)
    static let pavers = UImage(image: .pavers)
    static let fence = UImage(image: .fence)

    static let quote = UImage(image: .quote)
    static let quoteReady = UImage(image: .quoteReady)
    
    /// ------------------ Images ---------------------------------
    static let emptyProjects = UImage(image: .emptyProjects)
    static let cornerFill = UImage(image: .cornerFill)

}

 struct UImage: View{
    var image: ImageResource
     var size: CGFloat = 16
    var body: some View{
        Image(image).font(.system(size: size))
    }
}
