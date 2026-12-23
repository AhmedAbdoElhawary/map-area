import Foundation

enum Strings {
    static func addAPriceText(_ zone: String) -> LocalizedStringResource {
        LocalizedStringResource("addAPriceText", defaultValue: "\(zone) · Add a price to include it")
    }
    static let addPrice = LocalizedStringResource("addPrice", defaultValue: "Add price")
    static let addYourLogo = LocalizedStringResource("addYourLogo", defaultValue: "Add your logo")
    static let allMaterialsForText = LocalizedStringResource("allMaterialsForText", defaultValue: "All materials for this zone")
    static let allowLocation = LocalizedStringResource("allowLocation", defaultValue: "Allow location")
    static let app = LocalizedStringResource("app", defaultValue: "App")
    static let arabic = LocalizedStringResource("arabic", defaultValue: "العربية")
    static func areaMaterialPerimeter(area: String, material: String, perimeter: String) -> LocalizedStringResource {
        LocalizedStringResource("areaMaterialPerimeter", defaultValue: "\(area) · \(material) · \(perimeter) perimeter")
    }
    static func at(area: String, depth: String) -> LocalizedStringResource {
        LocalizedStringResource("at", defaultValue: "\(area) at \(depth)")
    }
    static func automatic(_ unit: String) -> LocalizedStringResource {
        LocalizedStringResource("automatic", defaultValue: "Automatic · \(unit)")
    }
    static let backToMyText = LocalizedStringResource("backToMyText", defaultValue: "Back to my project")
    static let backyard = LocalizedStringResource("backyard", defaultValue: "Backyard")
    static let backyardLawn = LocalizedStringResource("backyardLawn", defaultValue: "Backyard lawn")
    static let businessDetails = LocalizedStringResource("businessDetails", defaultValue: "Business details")
    static let businessName = LocalizedStringResource("businessName", defaultValue: "Business name")
    static let byTheFoot = LocalizedStringResource("byTheFoot", defaultValue: "by the foot")
    static let cancel = LocalizedStringResource("cancel", defaultValue: "Cancel")
    static let cancelCutOut = LocalizedStringResource("cancelCutOut", defaultValue: "Cancel cut-out")
    static let chooseLogo = LocalizedStringResource("chooseLogo", defaultValue: "Choose logo")
    static let chooseSodMulchText = LocalizedStringResource("chooseSodMulchText", defaultValue: "Choose sod, mulch, pavers or fence and add your own prices. Plotwise turns them into a clean PDF quote you can send from your phone.")
    static let client = LocalizedStringResource("client", defaultValue: "Client")
    static let clientName = LocalizedStringResource("clientName", defaultValue: "Client name")
    static let closeCutOut = LocalizedStringResource("closeCutOut", defaultValue: "Close cut-out")
    static let closeShape = LocalizedStringResource("closeShape", defaultValue: "Close shape")
    static let closeTheCutOutText = LocalizedStringResource("closeTheCutOutText", defaultValue: "Close the cut-out and its area comes off the lawn.")
    static func cornerPlaced(_ number: Int) -> LocalizedStringResource {
        LocalizedStringResource("cornerPlaced", defaultValue: "Corner \(number) placed")
    }
    static let corners = LocalizedStringResource("corners", defaultValue: "Corners")
    static let createQuotePdf = LocalizedStringResource("createQuotePdf", defaultValue: "Create quote PDF")
    static let currency = LocalizedStringResource("currency", defaultValue: "Currency")
    static func cutOut(zone: String, number: Int) -> LocalizedStringResource {
        LocalizedStringResource("cutOut", defaultValue: "\(zone) · Cut-out \(number)")
    }
    static let cutOutEdgesCrossText = LocalizedStringResource("cutOutEdgesCrossText", defaultValue: "Cut-out edges cross. Move or undo a corner.")
    static let cutOuts = LocalizedStringResource("cutOuts", defaultValue: "Cut-outs")
    static let cutOutTapItsText = LocalizedStringResource("cutOutTapItsText", defaultValue: "Cut-out: tap its first corner to close")
    static let defaultWaste = LocalizedStringResource("defaultWaste", defaultValue: "Default waste")
    static let done = LocalizedStringResource("done", defaultValue: "Done")
    static func dotJoined(first: String, second: String) -> LocalizedStringResource {
        LocalizedStringResource("dotJoined", defaultValue: "\(first) · \(second)")
    }
    static let draft = LocalizedStringResource("draft", defaultValue: "Draft")
    static func drawing(_ zone: String) -> LocalizedStringResource {
        LocalizedStringResource("drawing", defaultValue: "\(zone) · Drawing")
    }
    static let driveway = LocalizedStringResource("driveway", defaultValue: "Driveway")
    static let eachZoneGetsText = LocalizedStringResource("eachZoneGetsText", defaultValue: "Each zone gets its own shape, material and price. The quote adds them all up.")
    static let editDetails = LocalizedStringResource("editDetails", defaultValue: "Edit details")
    static let email = LocalizedStringResource("email", defaultValue: "Email")
    static let emailPlaceholder = LocalizedStringResource("emailPlaceholder", defaultValue: "you@yourbusiness.com")
    static let english = LocalizedStringResource("english", defaultValue: "English")
    static let estimateNotAText = LocalizedStringResource("estimateNotAText", defaultValue: "“Estimate, not a survey” note")
    static let fence = LocalizedStringResource("fence", defaultValue: "Fence")
    static let fences = LocalizedStringResource("fences", defaultValue: "Fences")
    static let forPaversOrText = LocalizedStringResource("forPaversOrText", defaultValue: "for pavers or concrete")
    static let forSodOrText = LocalizedStringResource("forSodOrText", defaultValue: "for sod or seed")
    static let freePlan = LocalizedStringResource("freePlan", defaultValue: "Free plan")
    static let frontYard = LocalizedStringResource("frontYard", defaultValue: "Front yard")
    static let frontYardAndText = LocalizedStringResource("frontYardAndText", defaultValue: "Front yard and backyard in one project, minus the pool.")
    static let ft = LocalizedStringResource("ft", defaultValue: "ft")
    static let ftOfEdges = LocalizedStringResource("ftOfEdges", defaultValue: "ft of edges")
    static let ftOfFence = LocalizedStringResource("ftOfFence", defaultValue: "ft of fence")
    static let getPro = LocalizedStringResource("getPro", defaultValue: "Get Pro")
    static let getStarted = LocalizedStringResource("getStarted", defaultValue: "Get started")
    static let greenEdgeLandscaping = LocalizedStringResource("greenEdgeLandscaping", defaultValue: "Green Edge Landscaping")
    static let help = LocalizedStringResource("help", defaultValue: "Help")
    static let helpAndFeedback = LocalizedStringResource("helpAndFeedback", defaultValue: "Help and feedback")
    static let howItLooksText = LocalizedStringResource("howItLooksText", defaultValue: "How it looks on a quote")
    static func inclWaste(quantity: String, waste: String) -> LocalizedStringResource {
        LocalizedStringResource("inclWaste", defaultValue: "\(quantity), incl. \(waste) waste")
    }
    static let inTheQuote = LocalizedStringResource("inTheQuote", defaultValue: "In the quote")
    static let iphoneLanguage = LocalizedStringResource("iphoneLanguage", defaultValue: "iPhone language")
    static let item = LocalizedStringResource("item", defaultValue: "Item")
    static let keepCutOutInsideText = LocalizedStringResource("keepCutOutInsideText", defaultValue: "Keep the cut-out inside the shape")
    static let language = LocalizedStringResource("language", defaultValue: "Language")
    static let lawns = LocalizedStringResource("lawns", defaultValue: "Lawns")
    static let liftYourFingerText = LocalizedStringResource("liftYourFingerText", defaultValue: "Lift your finger to place it")
    static let logo = LocalizedStringResource("logo", defaultValue: "Logo")
    static let madeWithPlotwise = LocalizedStringResource("madeWithPlotwise", defaultValue: "Made with Plotwise")
    static let materialsPrices = LocalizedStringResource("materialsPrices", defaultValue: "Materials & prices")
    static let measure = LocalizedStringResource("measure", defaultValue: "Measure")
    static let measureAYardText = LocalizedStringResource("measureAYardText", defaultValue: "Measure a yard, a lot or a roof. Everything you measure is saved here.")
    static let measuredFromSatelliteText = LocalizedStringResource("measuredFromSatelliteText", defaultValue: "Measured from satellite imagery. This is an estimate, not a land survey: please confirm measurements on site.")
    static func measureEstimateDetail(quantity: String, price: String) -> LocalizedStringResource {
        LocalizedStringResource("measureEstimateDetail", defaultValue: "\(quantity) × \(price)")
    }
    static let measurements = LocalizedStringResource("measurements", defaultValue: "Measurements")
    static let measureTheGroundText = LocalizedStringResource("measureTheGroundText", defaultValue: "Measure the ground. Price the job.")
    static let meters = LocalizedStringResource("meters", defaultValue: "m")
    static let mulch = LocalizedStringResource("mulch", defaultValue: "Mulch")
    static let myLogo = LocalizedStringResource("myLogo", defaultValue: "My logo")
    static let name = LocalizedStringResource("name", defaultValue: "Name")
    static func nameSaving(_ name: String) -> LocalizedStringResource {
        LocalizedStringResource("nameSaving", defaultValue: "\(name) · Saving…")
    }
    static let newProject = LocalizedStringResource("newProject", defaultValue: "New project")
    static let newZone = LocalizedStringResource("newZone", defaultValue: "New zone")
    static let next = LocalizedStringResource("next", defaultValue: "Next")
    static let noAccountNeededText = LocalizedStringResource("noAccountNeededText", defaultValue: "No account needed. Projects stay on your iPhone and in your iCloud.")
    static let noMadeWithText = LocalizedStringResource("noMadeWithText", defaultValue: "No “Made with Plotwise” line on your PDFs.")
    static let noProjectsYet = LocalizedStringResource("noProjectsYet", defaultValue: "No projects yet")
    static let north = LocalizedStringResource("north", defaultValue: "N")
    static let noSubscriptionNoText = LocalizedStringResource("noSubscriptionNoText", defaultValue: "No subscription, no ads.")
    static let noteToTheText = LocalizedStringResource("noteToTheText", defaultValue: "Note to the client")
    static let notNow = LocalizedStringResource("notNow", defaultValue: "Not now")
    static let notSavedFixText = LocalizedStringResource("notSavedFixText", defaultValue: "Not saved: fix the shape")
    static let notSet = LocalizedStringResource("notSet", defaultValue: "Not set")
    static func number(_ number: String) -> LocalizedStringResource {
        LocalizedStringResource("number", defaultValue: "No. \(number)")
    }
    static func ofFreeProjectsText(used: Int, limit: Int) -> LocalizedStringResource {
        LocalizedStringResource("ofFreeProjectsText", defaultValue: "\(used) of \(limit) free projects used")
    }
    static func ofProjectsUsed(used: Int, limit: Int) -> LocalizedStringResource {
        LocalizedStringResource("ofProjectsUsed", defaultValue: "\(used) of \(limit) projects used")
    }
    static let oneTimePurchase = LocalizedStringResource("oneTimePurchase", defaultValue: "One-time purchase")
    static let onlyWhileYouText = LocalizedStringResource("onlyWhileYouText", defaultValue: "Only while you use the app")
    static let onThePdf = LocalizedStringResource("onThePdf", defaultValue: "On the PDF")
    static let optional = LocalizedStringResource("optional", defaultValue: "Optional")
    static let outlineAYardText = LocalizedStringResource("outlineAYardText", defaultValue: "Outline a yard, a lot or a roof on the satellite map. Get the area, the materials and a quote you can send.")
    static let patio = LocalizedStringResource("patio", defaultValue: "Patio")
    static let patios = LocalizedStringResource("patios", defaultValue: "Patios")
    static let pavers = LocalizedStringResource("pavers", defaultValue: "Pavers")
    static let payOnceMeasureText = LocalizedStringResource("payOnceMeasureText", defaultValue: "Pay once. Measure every job.")
    static let perimeter = LocalizedStringResource("perimeter", defaultValue: "Perimeter")
    static let phone = LocalizedStringResource("phone", defaultValue: "Phone")
    static let phoneEmail = LocalizedStringResource("phoneEmail", defaultValue: "Phone · Email")
    static let phoneEmailPlaceholder = LocalizedStringResource("phoneEmailPlaceholder", defaultValue: "[Phone] · [Email]")
    static let planDrawing = LocalizedStringResource("planDrawing", defaultValue: "Plan drawing")
    static func plotSaved(_ plot: String) -> LocalizedStringResource {
        LocalizedStringResource("plotSaved", defaultValue: "Plot \(plot) · Saved")
    }
    static let plotwise = LocalizedStringResource("plotwise", defaultValue: "Plotwise")
    static let plotwisePro = LocalizedStringResource("plotwisePro", defaultValue: "Plotwise Pro")
    static let plotwiseUsesYourText = LocalizedStringResource("plotwiseUsesYourText", defaultValue: "Plotwise uses your location only to open the map at your yard. It never stores or shares where you are.")
    static let pngOrJpgText = LocalizedStringResource("pngOrJpgText", defaultValue: "PNG or JPG. Shows at the top of every quote.")
    static let poolCutOut = LocalizedStringResource("poolCutOut", defaultValue: "Pool cut-out")
    static let preferNotToText = LocalizedStringResource("preferNotToText", defaultValue: "Prefer not to? Search any address instead")
    static let preparedFor = LocalizedStringResource("preparedFor", defaultValue: "PREPARED FOR")
    static let previewQuote = LocalizedStringResource("previewQuote", defaultValue: "Preview quote")
    static let price = LocalizedStringResource("price", defaultValue: "Price")
    static let priceItSendText = LocalizedStringResource("priceItSendText", defaultValue: "Price it. Send the quote.")
    static func pricePer(_ unit: String) -> LocalizedStringResource {
        LocalizedStringResource("pricePer", defaultValue: "Price per \(unit)")
    }
    static func pricesCardQuantity(quantity: String, waste: String) -> LocalizedStringResource {
        LocalizedStringResource("pricesCardQuantity", defaultValue: "\(quantity) + \(waste)")
    }
    static let privacy = LocalizedStringResource("privacy", defaultValue: "Privacy")
    static let privacyAndTerms = LocalizedStringResource("privacyAndTerms", defaultValue: "Privacy and terms")
    static let pro = LocalizedStringResource("pro", defaultValue: "Pro")
    static let proGivesYouText = LocalizedStringResource("proGivesYouText", defaultValue: "Pro gives you unlimited projects, zones and cut-outs, and quotes with your logo. One payment, no subscription.")
    static let projects = LocalizedStringResource("projects", defaultValue: "Projects")
    static func projectsRowSubtitle(area: String, zones: Int, date: String) -> LocalizedStringResource {
        LocalizedStringResource("projectsRowSubtitle", defaultValue: "\(area) · \(zones) · \(date)")
    }
    static func projectZone(project: String, zone: String) -> LocalizedStringResource {
        LocalizedStringResource("projectZone", defaultValue: "\(project) · Zone \(zone)")
    }
    static let putAStakeText = LocalizedStringResource("putAStakeText", defaultValue: "Put a stake on every corner of the yard. Drag any stake to fine-tune it, with a magnifier under your finger. Cut out the pool or shed the same way.")
    static let qty = LocalizedStringResource("qty", defaultValue: "Qty")
    static let quote = LocalizedStringResource("quote", defaultValue: "Quote")
    static let quoteCaps = LocalizedStringResource("quoteCaps", defaultValue: "QUOTE")
    static let quoteDetails = LocalizedStringResource("quoteDetails", defaultValue: "Quote details")
    static func quoteDetailsZoneDetail(zone: String, area: String, price: String) -> LocalizedStringResource {
        LocalizedStringResource("quoteDetailsZoneDetail", defaultValue: "\(zone) · \(area) · \(price)")
    }
    static let quoteReady = LocalizedStringResource("quoteReady", defaultValue: "Quote ready")
    static let quotes = LocalizedStringResource("quotes", defaultValue: "Quotes")
    static let quoteSent = LocalizedStringResource("quoteSent", defaultValue: "Quote sent")
    static let quotesWithYourText = LocalizedStringResource("quotesWithYourText", defaultValue: "Quotes with your logo")
    static let quoteTotal = LocalizedStringResource("quoteTotal", defaultValue: "Quote total")
    static let recent = LocalizedStringResource("recent", defaultValue: "Recent")
    static let restorePurchase = LocalizedStringResource("restorePurchase", defaultValue: "Restore purchase")
    static let results = LocalizedStringResource("results", defaultValue: "Results")
    static let roof = LocalizedStringResource("roof", defaultValue: "Roof")
    static let save = LocalizedStringResource("save", defaultValue: "Save")
    static let saving = LocalizedStringResource("saving", defaultValue: "Saving…")
    static let searchAnAddress = LocalizedStringResource("searchAnAddress", defaultValue: "Search an address")
    static let searchProjectsOrText = LocalizedStringResource("searchProjectsOrText", defaultValue: "Search projects or addresses")
    static let seePro = LocalizedStringResource("seePro", defaultValue: "See Pro")
    static let settings = LocalizedStringResource("settings", defaultValue: "Settings")
    static let sharePdf = LocalizedStringResource("sharePdf", defaultValue: "Share PDF")
    static let sides = LocalizedStringResource("sides", defaultValue: "Sides")
    static let sideYard = LocalizedStringResource("sideYard", defaultValue: "Side yard")
    static let siteAddress = LocalizedStringResource("siteAddress", defaultValue: "Site address")
    static let skip = LocalizedStringResource("skip", defaultValue: "Skip")
    static let sod = LocalizedStringResource("sod", defaultValue: "Sod")
    static let sodEstimate = LocalizedStringResource("sodEstimate", defaultValue: "Sod estimate")
    static let sqFt = LocalizedStringResource("sqFt", defaultValue: "sq ft")
    static let squareMeters = LocalizedStringResource("squareMeters", defaultValue: "m²")
    static let startDrawing = LocalizedStringResource("startDrawing", defaultValue: "Start drawing")
    static let startWhereYoureText = LocalizedStringResource("startWhereYoureText", defaultValue: "Start where you're standing")
    static let suggestions = LocalizedStringResource("suggestions", defaultValue: "Suggestions")
    static let syncWithIcloud = LocalizedStringResource("syncWithIcloud", defaultValue: "Sync with iCloud")
    static let tapEachCornerText = LocalizedStringResource("tapEachCornerText", defaultValue: "Tap each corner. That's it.")
    static let tapTheFirstCornerToCloseText = LocalizedStringResource("tapTheFirstCornerToCloseText", defaultValue: "Tap the first corner to close")
    static let tapTheFirstCornerToCloseTheShapeText = LocalizedStringResource("tapTheFirstCornerToCloseTheShapeText", defaultValue: "Tap the first corner to close the shape.")
    static let tapTheMapText = LocalizedStringResource("tapTheMapText", defaultValue: "Tap the map to place your first corner.")
    static let terms = LocalizedStringResource("terms", defaultValue: "Terms")
    static let thankYouForText = LocalizedStringResource("thankYouForText", defaultValue: "Thank you for backing an independent app. Everything is unlocked, for good.")
    static let theAreaAndText = LocalizedStringResource("theAreaAndText", defaultValue: "The area and the estimate come back when the edges stop crossing.")
    static let theAreaAppearsText = LocalizedStringResource("theAreaAppearsText", defaultValue: "The area appears when the shape is closed.")
    static let theFreePlanAddsText = LocalizedStringResource("theFreePlanAddsText", defaultValue: "The free plan adds “Made with Plotwise”. Pro removes it and adds your logo.")
    static let theFreePlanKeepsText = LocalizedStringResource("theFreePlanKeepsText", defaultValue: "The free plan keeps 3.")
    static let thisWeek = LocalizedStringResource("thisWeek", defaultValue: "This week")
    static let total = LocalizedStringResource("total", defaultValue: "Total")
    static let twoEdgesCrossText = LocalizedStringResource("twoEdgesCrossText", defaultValue: "Two edges cross. Drag a red corner to fix the shape.")
    static let undo = LocalizedStringResource("undo", defaultValue: "Undo")
    static let undoCorner = LocalizedStringResource("undoCorner", defaultValue: "Undo corner")
    static let units = LocalizedStringResource("units", defaultValue: "Units")
    static let unlimitedProjects = LocalizedStringResource("unlimitedProjects", defaultValue: "Unlimited projects")
    static func unlockProFor(_ price: String) -> LocalizedStringResource {
        LocalizedStringResource("unlockProFor", defaultValue: "Unlock Pro for \(price)")
    }
    static let useMyLocation = LocalizedStringResource("useMyLocation", defaultValue: "Use my location")
    static let waste = LocalizedStringResource("waste", defaultValue: "Waste")
    static let websiteOptional = LocalizedStringResource("websiteOptional", defaultValue: "Website (optional)")
    static let websitePlaceholder = LocalizedStringResource("websitePlaceholder", defaultValue: "yourbusiness.com")
    static let whatYouCanText = LocalizedStringResource("whatYouCanText", defaultValue: "What you can measure")
    static let wheresTheGround = LocalizedStringResource("wheresTheGround", defaultValue: "Where's the ground?")
    static func whileDragging(delta: String, total: String) -> LocalizedStringResource {
        LocalizedStringResource("whileDragging", defaultValue: "\(delta) while dragging · \(total)")
    }
    static let whoIsThisText = LocalizedStringResource("whoIsThisText", defaultValue: "Who is this quote for?")
    static func withWaste(quantity: String, waste: String) -> LocalizedStringResource {
        LocalizedStringResource("withWaste", defaultValue: "\(quantity), with \(waste) waste")
    }
    static let youCanChangeText = LocalizedStringResource("youCanChangeText", defaultValue: "You can change this any time in Settings.")
    static let yourBusinessName = LocalizedStringResource("yourBusinessName", defaultValue: "Your business name")
    static let yourBusinessNamePlaceholder = LocalizedStringResource("yourBusinessNamePlaceholder", defaultValue: "[Your business name]")
    static let yourePro = LocalizedStringResource("yourePro", defaultValue: "You're Pro")
    static let yourLogo = LocalizedStringResource("yourLogo", defaultValue: "Your logo")
    static let yourPhoneNumber = LocalizedStringResource("yourPhoneNumber", defaultValue: "Your phone number")
    static let yourPricesSavedText = LocalizedStringResource("yourPricesSavedText", defaultValue: "Your prices, saved for every project. Plotwise never guesses them.")
    static func zone(_ number: Int) -> LocalizedStringResource {
        LocalizedStringResource("zone", defaultValue: "Zone \(number)")
    }
    static let zoneName = LocalizedStringResource("zoneName", defaultValue: "Zone name")
    static let zonesAndCutOuts = LocalizedStringResource("zonesAndCutOuts", defaultValue: "Zones and cut-outs")
    static let zonesInThisText = LocalizedStringResource("zonesInThisText", defaultValue: "Zones in this quote")
    static let zoomInCloseText = LocalizedStringResource("zoomInCloseText", defaultValue: "Zoom in close for the most exact edges.")
    static let closeProject = LocalizedStringResource("closeProject", defaultValue: "Close project")
    static let mapStyle = LocalizedStringResource("mapStyle", defaultValue: "Map style")
}
