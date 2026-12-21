import Foundation

/// key = name, arabic is in Localizable.xcstrings
enum Strings {
    static func adjustDelta(delta: String, total: String) -> LocalizedStringResource {
        LocalizedStringResource("adjustDelta", defaultValue: "\(delta) while dragging · \(total)")
    }
    static let adjustHint = LocalizedStringResource("adjustHint", defaultValue: "Lift your finger to place it")
    static let appName = LocalizedStringResource("appName", defaultValue: "Plotwise")
    static let arabic = LocalizedStringResource("arabic", defaultValue: "العربية")
    static let businessChooseLogo = LocalizedStringResource("businessChooseLogo", defaultValue: "Choose logo")
    static let businessDetails = LocalizedStringResource("businessDetails", defaultValue: "Business details")
    static let businessEmail = LocalizedStringResource("businessEmail", defaultValue: "Email")
    static let businessEmailPlaceholder = LocalizedStringResource("businessEmailPlaceholder", defaultValue: "you@yourbusiness.com")
    static let businessLogo = LocalizedStringResource("businessLogo", defaultValue: "Your logo")
    static let businessLogoHint = LocalizedStringResource("businessLogoHint", defaultValue: "PNG or JPG. Shows at the top of every quote.")
    static let businessName = LocalizedStringResource("businessName", defaultValue: "Business name")
    static let businessNamePlaceholder = LocalizedStringResource("businessNamePlaceholder", defaultValue: "Green Edge Landscaping")
    static let businessPhone = LocalizedStringResource("businessPhone", defaultValue: "Phone")
    static let businessPhonePlaceholder = LocalizedStringResource("businessPhonePlaceholder", defaultValue: "Your phone number")
    static let businessPreview = LocalizedStringResource("businessPreview", defaultValue: "How it looks on a quote")
    static let businessPreviewContact = LocalizedStringResource("businessPreviewContact", defaultValue: "Phone · Email")
    static let businessPreviewName = LocalizedStringResource("businessPreviewName", defaultValue: "Your business name")
    static let businessWebsite = LocalizedStringResource("businessWebsite", defaultValue: "Website (optional)")
    static let businessWebsitePlaceholder = LocalizedStringResource("businessWebsitePlaceholder", defaultValue: "yourbusiness.com")
    static let cancel = LocalizedStringResource("cancel", defaultValue: "Cancel")
    static let createQuotePdf = LocalizedStringResource("createQuotePdf", defaultValue: "Create quote PDF")
    static let cutoutBody = LocalizedStringResource("cutoutBody", defaultValue: "Close the cut-out and its area comes off the lawn.")
    static let cutoutCancel = LocalizedStringResource("cutoutCancel", defaultValue: "Cancel cut-out")
    static let cutoutClose = LocalizedStringResource("cutoutClose", defaultValue: "Close cut-out")
    static let cutoutHint = LocalizedStringResource("cutoutHint", defaultValue: "Cut-out: tap its first corner to close")
    static let cutoutNameLabel = LocalizedStringResource("cutoutNameLabel", defaultValue: "Name")
    static func cutoutOverline(zone: String, number: Int) -> LocalizedStringResource {
        LocalizedStringResource("cutoutOverline", defaultValue: "\(zone) · Cut-out \(number)")
    }
    static let cutoutStatCutouts = LocalizedStringResource("cutoutStatCutouts", defaultValue: "Cut-outs")
    static let done = LocalizedStringResource("done", defaultValue: "Done")
    static func dotJoined(first: String, second: String) -> LocalizedStringResource {
        LocalizedStringResource("dotJoined", defaultValue: "\(first) · \(second)")
    }
    static let drawingBody = LocalizedStringResource("drawingBody", defaultValue: "The area appears when the shape is closed.")
    static let drawingCloseShape = LocalizedStringResource("drawingCloseShape", defaultValue: "Close shape")
    static let drawingEdgesUnit = LocalizedStringResource("drawingEdgesUnit", defaultValue: "ft of edges")
    static let drawingHint = LocalizedStringResource("drawingHint", defaultValue: "Tap the first corner to close")
    static func drawingOverline(_ zone: String) -> LocalizedStringResource {
        LocalizedStringResource("drawingOverline", defaultValue: "\(zone) · Drawing")
    }
    static let drawingStatCorners = LocalizedStringResource("drawingStatCorners", defaultValue: "Corners")
    static let drawingUndoCorner = LocalizedStringResource("drawingUndoCorner", defaultValue: "Undo corner")
    static let english = LocalizedStringResource("english", defaultValue: "English")
    static let freePlan = LocalizedStringResource("freePlan", defaultValue: "Free plan")
    static let invalidBanner = LocalizedStringResource("invalidBanner", defaultValue: "Two edges cross. Drag a red corner to fix the shape.")
    static let invalidBody = LocalizedStringResource("invalidBody", defaultValue: "The area and the estimate come back when the edges stop crossing.")
    static let invalidTopbar = LocalizedStringResource("invalidTopbar", defaultValue: "Not saved: fix the shape")
    static let language = LocalizedStringResource("language", defaultValue: "Language")
    static let languageSystem = LocalizedStringResource("languageSystem", defaultValue: "iPhone language")
    static let locationAllow = LocalizedStringResource("locationAllow", defaultValue: "Allow location")
    static let locationBody = LocalizedStringResource("locationBody", defaultValue: "Plotwise uses your location only to open the map at your yard. It never stores or shares where you are.")
    static let locationChangeLater = LocalizedStringResource("locationChangeLater", defaultValue: "You can change this any time in Settings.")
    static let locationSearchInstead = LocalizedStringResource("locationSearchInstead", defaultValue: "Prefer not to? Search any address instead")
    static let locationTitle = LocalizedStringResource("locationTitle", defaultValue: "Start where you're standing")
    static let locationWhileUsing = LocalizedStringResource("locationWhileUsing", defaultValue: "Only while you use the app")
    static let mapSearchAddress = LocalizedStringResource("mapSearchAddress", defaultValue: "Search an address")
    static func mapTopbarSaved(_ plot: String) -> LocalizedStringResource {
        LocalizedStringResource("mapTopbarSaved", defaultValue: "Plot \(plot) · Saved")
    }
    static func mapTopbarSaving(_ name: String) -> LocalizedStringResource {
        LocalizedStringResource("mapTopbarSaving", defaultValue: "\(name) · Saving…")
    }
    static let mapTopbarSavingShort = LocalizedStringResource("mapTopbarSavingShort", defaultValue: "Saving…")
    static let materialFence = LocalizedStringResource("materialFence", defaultValue: "Fence")
    static let materialMulch = LocalizedStringResource("materialMulch", defaultValue: "Mulch")
    static let materialPavers = LocalizedStringResource("materialPavers", defaultValue: "Pavers")
    static let materialSod = LocalizedStringResource("materialSod", defaultValue: "Sod")
    static let measure = LocalizedStringResource("measure", defaultValue: "Measure")
    static func measureEstimateDetail(quantity: String, price: String) -> LocalizedStringResource {
        LocalizedStringResource("measureEstimateDetail", defaultValue: "\(quantity) × \(price)")
    }
    static func measureEstimateTitle(quantity: String, waste: String) -> LocalizedStringResource {
        LocalizedStringResource("measureEstimateTitle", defaultValue: "\(quantity), with \(waste) waste")
    }
    static func measureOverline(project: String, zone: String) -> LocalizedStringResource {
        LocalizedStringResource("measureOverline", defaultValue: "\(project) · Zone \(zone)")
    }
    static let measureStatCutout = LocalizedStringResource("measureStatCutout", defaultValue: "Pool cut-out")
    static let measureStatPerimeter = LocalizedStringResource("measureStatPerimeter", defaultValue: "Perimeter")
    static let measureStatSides = LocalizedStringResource("measureStatSides", defaultValue: "Sides")
    static let newMapBody = LocalizedStringResource("newMapBody", defaultValue: "Tap the map to place your first corner.")
    static let newMapTip = LocalizedStringResource("newMapTip", defaultValue: "Zoom in close for the most exact edges.")
    static let newMapTitle = LocalizedStringResource("newMapTitle", defaultValue: "Where's the ground?")
    static let newProject = LocalizedStringResource("newProject", defaultValue: "New project")
    static let next = LocalizedStringResource("next", defaultValue: "Next")
    static let notNow = LocalizedStringResource("notNow", defaultValue: "Not now")
    static let onboardingDrawBody = LocalizedStringResource("onboardingDrawBody", defaultValue: "Put a stake on every corner of the yard. Drag any stake to fine-tune it, with a magnifier under your finger. Cut out the pool or shed the same way.")
    static let onboardingDrawHint = LocalizedStringResource("onboardingDrawHint", defaultValue: "Tap the first corner to close the shape.")
    static let onboardingDrawTitle = LocalizedStringResource("onboardingDrawTitle", defaultValue: "Tap each corner. That's it.")
    static func onboardingDrawToast(_ number: Int) -> LocalizedStringResource {
        LocalizedStringResource("onboardingDrawToast", defaultValue: "Corner \(number) placed")
    }
    static let onboardingGetStarted = LocalizedStringResource("onboardingGetStarted", defaultValue: "Get started")
    static let onboardingMeasureBody = LocalizedStringResource("onboardingMeasureBody", defaultValue: "Outline a yard, a lot or a roof on the satellite map. Get the area, the materials and a quote you can send.")
    static let onboardingMeasureCardEstimate = LocalizedStringResource("onboardingMeasureCardEstimate", defaultValue: "Sod estimate")
    static let onboardingMeasureCardTitle = LocalizedStringResource("onboardingMeasureCardTitle", defaultValue: "Backyard lawn")
    static let onboardingMeasurePrivacy = LocalizedStringResource("onboardingMeasurePrivacy", defaultValue: "No account needed. Projects stay on your iPhone and in your iCloud.")
    static let onboardingMeasureTitle = LocalizedStringResource("onboardingMeasureTitle", defaultValue: "Measure the ground. Price the job.")
    static let onboardingPriceBody = LocalizedStringResource("onboardingPriceBody", defaultValue: "Choose sod, mulch, pavers or fence and add your own prices. Plotwise turns them into a clean PDF quote you can send from your phone.")
    static let onboardingPriceTitle = LocalizedStringResource("onboardingPriceTitle", defaultValue: "Price it. Send the quote.")
    static let optional = LocalizedStringResource("optional", defaultValue: "Optional")
    static let paywallFeatureLogo = LocalizedStringResource("paywallFeatureLogo", defaultValue: "Quotes with your logo")
    static let paywallFeatureLogoDetail = LocalizedStringResource("paywallFeatureLogoDetail", defaultValue: "No “Made with Plotwise” line on your PDFs.")
    static let paywallFeatureProjects = LocalizedStringResource("paywallFeatureProjects", defaultValue: "Unlimited projects")
    static let paywallFeatureProjectsDetail = LocalizedStringResource("paywallFeatureProjectsDetail", defaultValue: "The free plan keeps 3.")
    static let paywallFeatureZones = LocalizedStringResource("paywallFeatureZones", defaultValue: "Zones and cut-outs")
    static let paywallFeatureZonesDetail = LocalizedStringResource("paywallFeatureZonesDetail", defaultValue: "Front yard and backyard in one project, minus the pool.")
    static let paywallPlanDetail = LocalizedStringResource("paywallPlanDetail", defaultValue: "No subscription, no ads.")
    static let paywallPlanTitle = LocalizedStringResource("paywallPlanTitle", defaultValue: "One-time purchase")
    static let paywallPrivacy = LocalizedStringResource("paywallPrivacy", defaultValue: "Privacy")
    static let paywallSubtitle = LocalizedStringResource("paywallSubtitle", defaultValue: "Pay once. Measure every job.")
    static let paywallTerms = LocalizedStringResource("paywallTerms", defaultValue: "Terms")
    static let paywallTitle = LocalizedStringResource("paywallTitle", defaultValue: "Plotwise Pro")
    static func paywallUnlock(_ price: String) -> LocalizedStringResource {
        LocalizedStringResource("paywallUnlock", defaultValue: "Unlock Pro for \(price)")
    }
    static let pricesAddPrice = LocalizedStringResource("pricesAddPrice", defaultValue: "Add price")
    static let pricesAllMaterials = LocalizedStringResource("pricesAllMaterials", defaultValue: "All materials for this zone")
    static let pricesBody = LocalizedStringResource("pricesBody", defaultValue: "Your prices, saved for every project. Plotwise never guesses them.")
    static func pricesCardQuantity(quantity: String, waste: String) -> LocalizedStringResource {
        LocalizedStringResource("pricesCardQuantity", defaultValue: "\(quantity) + \(waste)")
    }
    static let pricesInQuote = LocalizedStringResource("pricesInQuote", defaultValue: "In the quote")
    static func pricesMulchQuantity(area: String, depth: String) -> LocalizedStringResource {
        LocalizedStringResource("pricesMulchQuantity", defaultValue: "\(area) at \(depth)")
    }
    static func pricesPricePerUnit(_ unit: String) -> LocalizedStringResource {
        LocalizedStringResource("pricesPricePerUnit", defaultValue: "Price per \(unit)")
    }
    static let pricesTitle = LocalizedStringResource("pricesTitle", defaultValue: "Materials & prices")
    static let pricesWaste = LocalizedStringResource("pricesWaste", defaultValue: "Waste")
    static let pro = LocalizedStringResource("pro", defaultValue: "Pro")
    static let projects = LocalizedStringResource("projects", defaultValue: "Projects")
    static let projectsEmptyBody = LocalizedStringResource("projectsEmptyBody", defaultValue: "Measure a yard, a lot or a roof. Everything you measure is saved here.")
    static let projectsEmptyExamples = LocalizedStringResource("projectsEmptyExamples", defaultValue: "What you can measure")
    static let projectsEmptyFences = LocalizedStringResource("projectsEmptyFences", defaultValue: "Fences")
    static let projectsEmptyFencesDetail = LocalizedStringResource("projectsEmptyFencesDetail", defaultValue: "by the foot")
    static let projectsEmptyLawns = LocalizedStringResource("projectsEmptyLawns", defaultValue: "Lawns")
    static let projectsEmptyLawnsDetail = LocalizedStringResource("projectsEmptyLawnsDetail", defaultValue: "for sod or seed")
    static let projectsEmptyPatios = LocalizedStringResource("projectsEmptyPatios", defaultValue: "Patios")
    static let projectsEmptyPatiosDetail = LocalizedStringResource("projectsEmptyPatiosDetail", defaultValue: "for pavers or concrete")
    static let projectsEmptyTitle = LocalizedStringResource("projectsEmptyTitle", defaultValue: "No projects yet")
    static func projectsFreeLimit(used: Int, limit: Int) -> LocalizedStringResource {
        LocalizedStringResource("projectsFreeLimit", defaultValue: "\(used) of \(limit) free projects used")
    }
    static let projectsProPitch = LocalizedStringResource("projectsProPitch", defaultValue: "Pro gives you unlimited projects, zones and cut-outs, and quotes with your logo. One payment, no subscription.")
    static func projectsRowSubtitle(area: String, zones: Int, date: String) -> LocalizedStringResource {
        LocalizedStringResource("projectsRowSubtitle", defaultValue: "\(area) · \(zones) · \(date)")
    }
    static let projectsSearchPlaceholder = LocalizedStringResource("projectsSearchPlaceholder", defaultValue: "Search projects or addresses")
    static let projectsSectionThisWeek = LocalizedStringResource("projectsSectionThisWeek", defaultValue: "This week")
    static let projectsSeePro = LocalizedStringResource("projectsSeePro", defaultValue: "See Pro")
    static let projectsStatusDraft = LocalizedStringResource("projectsStatusDraft", defaultValue: "Draft")
    static let projectsStatusQuoteReady = LocalizedStringResource("projectsStatusQuoteReady", defaultValue: "Quote ready")
    static let projectsStatusQuoteSent = LocalizedStringResource("projectsStatusQuoteSent", defaultValue: "Quote sent")
    static let proSuccessAddLogo = LocalizedStringResource("proSuccessAddLogo", defaultValue: "Add your logo")
    static let proSuccessBack = LocalizedStringResource("proSuccessBack", defaultValue: "Back to my project")
    static let proSuccessBody = LocalizedStringResource("proSuccessBody", defaultValue: "Thank you for backing an independent app. Everything is unlocked, for good.")
    static let proSuccessTitle = LocalizedStringResource("proSuccessTitle", defaultValue: "You're Pro")
    static let quoteBusinessPlaceholder = LocalizedStringResource("quoteBusinessPlaceholder", defaultValue: "[Your business name]")
    static let quoteContactPlaceholder = LocalizedStringResource("quoteContactPlaceholder", defaultValue: "[Phone] · [Email]")
    static let quoteDetailsClientName = LocalizedStringResource("quoteDetailsClientName", defaultValue: "Client name")
    static let quoteDetailsClientNamePlaceholder = LocalizedStringResource("quoteDetailsClientNamePlaceholder", defaultValue: "Who is this quote for?")
    static let quoteDetailsMyLogo = LocalizedStringResource("quoteDetailsMyLogo", defaultValue: "My logo")
    static let quoteDetailsNote = LocalizedStringResource("quoteDetailsNote", defaultValue: "Note to the client")
    static let quoteDetailsPlanDrawing = LocalizedStringResource("quoteDetailsPlanDrawing", defaultValue: "Plan drawing")
    static let quoteDetailsPreview = LocalizedStringResource("quoteDetailsPreview", defaultValue: "Preview quote")
    static let quoteDetailsSectionClient = LocalizedStringResource("quoteDetailsSectionClient", defaultValue: "Client")
    static let quoteDetailsSectionOnPdf = LocalizedStringResource("quoteDetailsSectionOnPdf", defaultValue: "On the PDF")
    static let quoteDetailsSectionZones = LocalizedStringResource("quoteDetailsSectionZones", defaultValue: "Zones in this quote")
    static let quoteDetailsSiteAddress = LocalizedStringResource("quoteDetailsSiteAddress", defaultValue: "Site address")
    static let quoteDetailsTitle = LocalizedStringResource("quoteDetailsTitle", defaultValue: "Quote details")
    static let quoteDetailsTotal = LocalizedStringResource("quoteDetailsTotal", defaultValue: "Quote total")
    static func quoteDetailsZoneDetail(zone: String, area: String, price: String) -> LocalizedStringResource {
        LocalizedStringResource("quoteDetailsZoneDetail", defaultValue: "\(zone) · \(area) · \(price)")
    }
    static func quoteDetailsZoneNeedsPrice(_ zone: String) -> LocalizedStringResource {
        LocalizedStringResource("quoteDetailsZoneNeedsPrice", defaultValue: "\(zone) · Add a price to include it")
    }
    static let quoteDocDisclaimer = LocalizedStringResource("quoteDocDisclaimer", defaultValue: "Measured from satellite imagery. This is an estimate, not a land survey: please confirm measurements on site.")
    static let quoteDocItem = LocalizedStringResource("quoteDocItem", defaultValue: "Item")
    static func quoteDocLine(quantity: String, waste: String) -> LocalizedStringResource {
        LocalizedStringResource("quoteDocLine", defaultValue: "\(quantity), incl. \(waste) waste")
    }
    static let quoteDocMadeWith = LocalizedStringResource("quoteDocMadeWith", defaultValue: "Made with Plotwise")
    static let quoteDocNorth = LocalizedStringResource("quoteDocNorth", defaultValue: "N")
    static func quoteDocNumber(_ number: String) -> LocalizedStringResource {
        LocalizedStringResource("quoteDocNumber", defaultValue: "No. \(number)")
    }
    static let quoteDocOverline = LocalizedStringResource("quoteDocOverline", defaultValue: "QUOTE")
    static let quoteDocPreparedFor = LocalizedStringResource("quoteDocPreparedFor", defaultValue: "PREPARED FOR")
    static let quoteDocPrice = LocalizedStringResource("quoteDocPrice", defaultValue: "Price")
    static let quoteDocQuantity = LocalizedStringResource("quoteDocQuantity", defaultValue: "Qty")
    static func quoteDocSummary(area: String, material: String, perimeter: String) -> LocalizedStringResource {
        LocalizedStringResource("quoteDocSummary", defaultValue: "\(area) · \(material) · \(perimeter) perimeter")
    }
    static let quoteEditDetails = LocalizedStringResource("quoteEditDetails", defaultValue: "Edit details")
    static let quoteFreeNote = LocalizedStringResource("quoteFreeNote", defaultValue: "The free plan adds “Made with Plotwise”. Pro removes it and adds your logo.")
    static let quoteLogoPlaceholder = LocalizedStringResource("quoteLogoPlaceholder", defaultValue: "Logo")
    static let quoteTitle = LocalizedStringResource("quoteTitle", defaultValue: "Quote")
    static let restorePurchase = LocalizedStringResource("restorePurchase", defaultValue: "Restore purchase")
    static let save = LocalizedStringResource("save", defaultValue: "Save")
    static let searchSectionRecent = LocalizedStringResource("searchSectionRecent", defaultValue: "Recent")
    static let searchSectionResults = LocalizedStringResource("searchSectionResults", defaultValue: "Results")
    static let searchUseMyLocation = LocalizedStringResource("searchUseMyLocation", defaultValue: "Use my location")
    static let settings = LocalizedStringResource("settings", defaultValue: "Settings")
    static let settingsCurrency = LocalizedStringResource("settingsCurrency", defaultValue: "Currency")
    static let settingsDefaultWaste = LocalizedStringResource("settingsDefaultWaste", defaultValue: "Default waste")
    static let settingsEstimateNote = LocalizedStringResource("settingsEstimateNote", defaultValue: "“Estimate, not a survey” note")
    static let settingsGetPro = LocalizedStringResource("settingsGetPro", defaultValue: "Get Pro")
    static let settingsHelpFeedback = LocalizedStringResource("settingsHelpFeedback", defaultValue: "Help and feedback")
    static let settingsIcloudSync = LocalizedStringResource("settingsIcloudSync", defaultValue: "Sync with iCloud")
    static let settingsNotSet = LocalizedStringResource("settingsNotSet", defaultValue: "Not set")
    static func settingsPlanUsage(used: Int, limit: Int) -> LocalizedStringResource {
        LocalizedStringResource("settingsPlanUsage", defaultValue: "\(used) of \(limit) projects used")
    }
    static let settingsPrivacyTerms = LocalizedStringResource("settingsPrivacyTerms", defaultValue: "Privacy and terms")
    static let settingsSectionApp = LocalizedStringResource("settingsSectionApp", defaultValue: "App")
    static let settingsSectionHelp = LocalizedStringResource("settingsSectionHelp", defaultValue: "Help")
    static let settingsSectionMeasurements = LocalizedStringResource("settingsSectionMeasurements", defaultValue: "Measurements")
    static let settingsSectionQuotes = LocalizedStringResource("settingsSectionQuotes", defaultValue: "Quotes")
    static let settingsUnits = LocalizedStringResource("settingsUnits", defaultValue: "Units")
    static func settingsUnitsValue(_ unit: String) -> LocalizedStringResource {
        LocalizedStringResource("settingsUnitsValue", defaultValue: "Automatic · \(unit)")
    }
    static let sharePdf = LocalizedStringResource("sharePdf", defaultValue: "Share PDF")
    static let skip = LocalizedStringResource("skip", defaultValue: "Skip")
    static let total = LocalizedStringResource("total", defaultValue: "Total")
    static let undo = LocalizedStringResource("undo", defaultValue: "Undo")
    static let unitFeetOfFence = LocalizedStringResource("unitFeetOfFence", defaultValue: "ft of fence")
    static let unitSquareFeet = LocalizedStringResource("unitSquareFeet", defaultValue: "sq ft")
    static let unitSquareMeters = LocalizedStringResource("unitSquareMeters", defaultValue: "m²")
    static func zoneDefaultName(_ number: Int) -> LocalizedStringResource {
        LocalizedStringResource("zoneDefaultName", defaultValue: "Zone \(number)")
    }
    static let zoneNewBody = LocalizedStringResource("zoneNewBody", defaultValue: "Each zone gets its own shape, material and price. The quote adds them all up.")
    static let zoneNewNameLabel = LocalizedStringResource("zoneNewNameLabel", defaultValue: "Zone name")
    static let zoneNewStartDrawing = LocalizedStringResource("zoneNewStartDrawing", defaultValue: "Start drawing")
    static let zoneNewSuggestions = LocalizedStringResource("zoneNewSuggestions", defaultValue: "Suggestions")
    static let zoneNewTitle = LocalizedStringResource("zoneNewTitle", defaultValue: "New zone")
    static let zoneSuggestionBackyard = LocalizedStringResource("zoneSuggestionBackyard", defaultValue: "Backyard")
    static let zoneSuggestionDriveway = LocalizedStringResource("zoneSuggestionDriveway", defaultValue: "Driveway")
    static let zoneSuggestionFrontYard = LocalizedStringResource("zoneSuggestionFrontYard", defaultValue: "Front yard")
    static let zoneSuggestionPatio = LocalizedStringResource("zoneSuggestionPatio", defaultValue: "Patio")
    static let zoneSuggestionRoof = LocalizedStringResource("zoneSuggestionRoof", defaultValue: "Roof")
    static let zoneSuggestionSideYard = LocalizedStringResource("zoneSuggestionSideYard", defaultValue: "Side yard")
}
