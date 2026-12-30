# Plotwise

Measure land from your phone. Tap the corners of a yard, a lot or a roof on the satellite map, and you get the area, the perimeter and a PDF you can send to a client.

It's a native iPhone app for iOS 18 and later, in English and Arabic.

<!-- TODO(ahmed): record the screen, save it as docs/images/demo.gif, then delete this line and the arrows around the next one -->
<!-- ![Measuring a yard](docs/images/demo.gif) -->

| Measure | Projects | PDF |
| --- | --- | --- |
| ![A yard on the map with its area](docs/images/measure.png) | ![The saved projects](docs/images/projects.png) | ![The PDF for the client](docs/images/pdf.png) |

| Cut-outs | Search | Settings |
| --- | --- | --- |
| ![A cut-out inside the area](docs/images/cutout.png) | ![Searching for an address](docs/images/search.png) | ![The settings in dark mode](docs/images/settings.png) |

## What it does

- Tap each corner on the map. Drag a corner to fix it, a magnifier helps you see the exact place.
- Cut out the pool or the shed.
- See the area in m², sq ft, acres, hectares, kirat or feddan.
- Save the project and open it again later.
- Export a PDF with the map, your price and a note for the client.
- No account and no ads. Projects stay on the phone.

The numbers are an estimate, not a land survey. Satellite photos can be old or a little shifted, so measure on site before you buy or build.

## Run it

You need a Mac with Xcode 27.

1. Clone the repo and open `map-area.xcodeproj`.
2. Pick an iPhone simulator and press Run.

To run it on your own iPhone, pick your team in Signing & Capabilities and change the bundle id.

The tests run with `Cmd + U`.

The feedback page sends nothing until it has a script link. The steps are in [feedback/Code.gs](feedback/Code.gs). Everything else works without it.

## The code

SwiftUI, SwiftData and MapKit, with no packages.

| Folder | What's in it |
| --- | --- |
| `map-area/Core` | colors, fonts, icons, texts and the shared views |
| `map-area/Feature/Onboarding` | the first screens |
| `map-area/Feature/Home/Tabs` | a folder for each tab: Map, Projects and Settings |
| `map-areaTests` | tests for the area and the units |
| `feedback` | the script that sends the feedback to my email |
| `docs` | the support and privacy pages |

## Contributing

Bugs, ideas and pull requests are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first, it's short.

## License

[MIT](LICENSE). The fonts, Fraunces and Amiri, have their own [open font](map-area/Core/Fonts/Fraunces-OFL.txt) [licenses](map-area/Core/Fonts/Amiri-OFL.txt).
