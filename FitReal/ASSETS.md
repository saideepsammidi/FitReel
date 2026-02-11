# FitReal - App Assets Guide

## App Icon Specifications

### Required Sizes
Create app icons in the following sizes for iOS:

- **1024x1024**: App Store
- **180x180**: iPhone (3x)
- **167x167**: iPad Pro
- **152x152**: iPad (2x)
- **120x120**: iPhone (2x)
- **87x87**: iPhone (3x) Settings
- **80x80**: iPad (2x) Settings
- **76x76**: iPad
- **60x60**: iPhone
- **58x58**: Settings (2x)
- **40x40**: iPad Spotlight
- **29x29**: Settings

### Design Recommendations

**Concept**: Modern, bold, fashion-forward

**Suggested Design Elements**:
- Black background with white "FR" monogram
- Or: Gradient background (blue to purple) with white t-shirt icon
- Or: Minimalist hanger icon in black on white
- Keep it simple and recognizable at small sizes

**Color Palette**:
- Primary: Black (#000000)
- Secondary: White (#FFFFFF)
- Accent: Blue (#007AFF) or custom brand color

## Creating Icons in Xcode

1. Create an asset catalog named `Assets.xcassets`
2. Add an App Icon set
3. Drag your icon files to the appropriate slots
4. Xcode will automatically generate all required sizes

## Launch Screen

Create a simple launch screen that matches your app's aesthetic:

```swift
// LaunchScreen.storyboard or SwiftUI
struct LaunchScreenView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 20) {
                Image(systemName: "tshirt.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                
                Text("FitReal")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.white)
            }
        }
    }
}
```

## Custom SF Symbols

The app uses built-in SF Symbols. Here are the main icons used:

- `house.fill` - Feed tab
- `person.fill` - Profile tab
- `camera.fill` - Camera button
- `tshirt.fill` - Outfit placeholder
- `clock.fill` - Time window indicator
- `checkmark.circle.fill` - Posted status
- `camera.rotate` - Flip camera
- `photo.on.rectangle` - Gallery access
- `xmark` - Close button

## Color Assets

Add these color assets to `Assets.xcassets`:

1. **AccentColor**
   - Light: Black (#000000)
   - Dark: White (#FFFFFF)

2. **BackgroundColor**
   - Light: White (#FFFFFF)
   - Dark: Black (#000000)

3. **CardBackground**
   - Light: Gray 100 (#F5F5F5)
   - Dark: Gray 800 (#1F1F1F)

## Typography

### Font Hierarchy

- **Large Title**: 34pt, Bold
- **Title**: 28pt, Bold
- **Headline**: 17pt, Semibold
- **Body**: 17pt, Regular
- **Caption**: 12pt, Regular

### Usage in Code

```swift
Text("FitReal")
    .font(.largeTitle)
    .fontWeight(.bold)

Text("Time to post!")
    .font(.headline)

Text("Posted 2h ago")
    .font(.caption)
    .foregroundColor(.secondary)
```

## Image Assets Checklist

- [ ] App Icon (all sizes)
- [ ] Launch Screen
- [ ] Placeholder images for empty states
- [ ] Default profile images
- [ ] Tutorial/onboarding images (if applicable)

## Branding Guidelines

**App Name**: FitReal
**Tagline**: "Share your daily fit" or "Daily outfit sharing"
**Voice**: Casual, friendly, encouraging
**Hashtag**: #FitReal

**Do's**:
- Keep UI clean and minimal
- Use bold, clear typography
- Emphasize the photo content
- Make CTAs obvious and accessible

**Don'ts**:
- Don't clutter with too many features
- Don't use complex animations that slow down the app
- Don't make critical actions hard to find
- Don't use too many colors

## Accessibility

Ensure all assets meet accessibility standards:

- **Contrast Ratio**: At least 4.5:1 for text
- **Touch Targets**: Minimum 44x44 points
- **Dynamic Type**: Support system font scaling
- **VoiceOver**: Label all images and buttons

```swift
// Example accessibility code
Image(systemName: "camera.fill")
    .accessibilityLabel("Camera")
    .accessibilityHint("Tap to open camera")

Button("Post") { }
    .accessibilityLabel("Post outfit")
    .accessibilityHint("Share your outfit photo")
```

## Screenshot Requirements

For App Store submission, prepare these screenshots:

**iPhone 15 Pro Max (6.7")**: 1290 x 2796 pixels
**iPhone 15 Pro (6.1")**: 1179 x 2556 pixels
**iPad Pro 12.9" (2nd gen)**: 2048 x 2732 pixels

**Suggested Screenshots**:
1. Feed view with multiple posts
2. Camera capture screen
3. Time window notification
4. Profile view with stats
5. Post preview before sharing

## Marketing Assets

Create additional assets for marketing:

- Social media banners (1200x630)
- App preview video (15-30 seconds)
- Feature graphics highlighting key features
- Tutorial images for onboarding
