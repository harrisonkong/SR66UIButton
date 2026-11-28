# <img src="./docs/logo256.jpg" width="40" height="40" alt="skyRoute66 logo" style="vertical-align:middle"> SR66UIButton

#### An enhanced UIButton class for UIKit that provides automatic corner rounding, dynamic title font scaling, and customizable background colors, borders, and appearance for different button states.

![Swift](https://img.shields.io/static/v1?label=Swift&message=6.0%20or%20above&color=%23FF4400&style=plastic)
![iOS](https://img.shields.io/static/v1?label=iOS&message=13.0%20or%20above&color=yellow&style=plastic)
![License](https://img.shields.io/static/v1?label=license&message=MIT&color=green&style=plastic)
![Category](https://img.shields.io/static/v1?label=category&message=User%20Interface&color=blue&style=plastic)

---

<img src="./docs/SR66UIButton.png" alt="SR66UIButton screenshot">

## VERSION HISTORY

| Version | Date | Description | Author |
| :--- | :--- | :--- | :--- |
| v1.0.0 | 2026-11-20 | Initial Swift Package Manager release | @harrisonkong |

## MINIMUM REQUIREMENTS

**Swift** 6.0 or above

**iOS** 13.0 or above

## DEPENDENCIES

- [SR66UIViewAutoCornerExtension](https://github.com/harrisonkong/SR66UIViewAutoCornerExtension) - 1.0.0 or above
- [SR66UIViewLengthCalculationBasis](https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis) - 1.0.0 or above

**Note:** **Swift Package Manager** will automatically resolve and install the required dependencies.

## WHAT IS IT?
`SR66UIButton` enhances the functionality of UIButton by providing these additional features:

### Dynamic Corner Radius

Allows you to dynamically calculate the corner radius based on one of the following:

- the width of the button
- the height of the button
- the length of the shorter edge of the button (width or height)
- the length of the longer edge of the button (width or height)
- a constant value

This is useful for buttons that change size (e.g. device rotation) or for catering to screen sizes of different devices (e.g., iPhone vs. iPad).

### Dynamic Font Scaling

Allows you to dynamically calculate the font size base on one of the following:

- the width of the button
- the height of the button
- the length of the shorter edge of the button (width or height)
- the length of the longer edge of the button (width or height)

This is useful for buttons that change size (e.g. device rotation) or for catering to screen sizes of different devices (e.g., iPhone vs. iPad)

The following examples show how this works. The top button has dynamic corner radius and dynamic font scaling turned on and the bottom button does not. The first screen is an iPhone, the second screen is an iPad. As you can see, the fixed sizes do not look right on the second screen.

<img src="./docs/iPhone.png" alt="iPhone screenshot" width="267" height="142"> <img src="./docs/iPad.jpg" alt="iPad screenshot" width="300" height="142">

### Border Customization
It also lets users customize the border width, color and alpha value for normal, highlighted and disabled states.

## INSTALLATION

### Swift Package Manager

In Xcode, select:

**File → Add Package Dependencies...**

Enter the Git repository URL:

```url
https://github.com/harrisonkong/SR66UIButton
```

Add the `SR66UIButton` package product to your application target.

Import the package in source files that use it:

```swift
import SR66UIButton
```

## HOW TO USE IT

### Interface Builder

1. Drop a UIButton in your view controller then change the class in the *Identity Inspector* pane to SR66UIButton like this:
	
	<img src="./docs/Identity-Inspector.png" alt="identity inspector pane screenshot" width="300">
	
	Note that you might need to wait for the design time code to compile after setting the class.
	
	#### ***** IMPORTANT!! *****
	
2. You must set the Button Type to Custom in the *Attribute Inspector* pane or the button will not render correctly:
	
	<img src="./docs/Button-Type-1.png" alt="attributes inspector pane screenshot"> <img src="./docs/Button-Type-2.png" alt="attributes inspector pane screenshot">
	
3. As with any UI elements, you must also ensure that your button is properly constrained or it might disappear when it is tapped.
	
4. There will be 28 inspectable variables at the *Attribute Inspector* pane:
	
	<img src="./docs/Attribute-Inspector-1.png" alt="attribute inspector pane screenshot" width="300">
	
	- The 1st attribute is **Auto Corner Rounding**, an on/off switch to control whether automatic corner radius calculation will be enabled.

	- The 2nd attribute **Corner Rounding Basis** is an integer that corresponds to the following:

		- 1 = width of the button
		- 2 = height of the button
		- 3 = shorter edge (width or height) of the button
		- 4 = longer edge (width or height) of the button
		- 5 = no calculation, set to a constant

		If this is set to a negative number, it will be assumed to be 1.
		If this is set to 0, it will default to 3.
		If this is set to any number greater than 5, it will be assumed to be 5.

	- The 3rd attribute is **Corner Radius Constant** which is a CGFloat. This is only used if the previous attribute is 5 (constant).

	- The 4th attribute is **Corner Radius Factor** which is a CGFloat that is used to divide the chosen length in the 2nd attribute to calculate the corner radius. For example, if this is set to 24 and the previous attribute is 2 = height, the corner radius will be set to the height of the button divided by 24. Experiment to get the desired result. This attribute is not used if the 2nd attribute is set to 5 (constant).
	  
	- The 5th attribute is **Auto Size Title Font**, an on/off switch to control whether dynamic font sizing will be enabled.

	- The 6th attribute **Auto Size Title Font Basis** is an integer that corresponds to the following:

		- 1 = width of the button
		- 2 = height of the button
		- 3 = shorter edge (width or height) of the button
		- 4 = longer edge (width or height) of the button

		If this is set to a negative number, it will be assumed to be 1.
		If this is set to 0, it will default to 3.
		If this is set to any number greater than 4, it will be assumed to be 4.

	- The 7th attribute is **Auto Size Title Font Factor** which is a CGFloat that is used to divide the chosen length in the 6th attribute to calculate the font size. For example, if this is set to 24 and the previous attribute is 2 = height, the font size will be set to the height of the button divided by 24. Experiment to get the desired result.
	  
	  - The 8th, 9th and 10th attributes are **Border Color**, **Border Alpha**, and **Border Width**. Which are self explanatory.
	  
	  - The 11th, 12th, 13th and 14th attribute are **Normal Bkg**, **Normal Bkg Alpha**, **Normal Text**, **Normal Text Alpha**. Which are the normal background color, normal background alpha, normal text color and normal text alpha, respectively.
	
		<img src="./docs/Attribute-Inspector-2.png" alt="attribute inspector pane screenshot" width="300">
	
	- The 15th, 16th and 17th attributes are **Hilite Bd Color**, **Hilite Bd Alpha**, and **Hilite Bd Width**, which are the highlighted border color, highlighted border alpha, and highlighted border width, respectively.

	- The 18th, 19th, 20th and 21st attributes are **Hilite Bkg**, **Hilite Bkg Alpha**, **Hilite Text**, and **Hilite Text Alpha**, which are the highlighted background color, highlighted background alpha, highlighted text color, and highlighted text alpha, respectively.
	  
	  - The 22nd - 24th attributes are **Disabled Bd Color**, **Disabled Bd Alpha**, and **Disabled Bd Width**. Which are the disabled border color, disabled border alpha, and disabled border width, respectively.
	  
	  - The 25th and 26th attributes are **Disabled Bkg** and **Disabled Bkg Alpha**. Which are the disabled background color and disabled background alpha, respectively.
	  
	  - The 27th and 28th attributes are **Disabled Text** and **Disabled Text Alpha**. Which are the disabled text color and disabled text alpha, respectively.
	    
	5. The immediate appearance of the button might differ from the one at runtime if the button size changes.

### Programmatically

Create an instance of the class and then set the attributes (see Interface Builder above for explanations of the attributes)

```swift
let myButton = SR66UIButton()

myButton.autoCornerRounding = true
myButton.roundingBasis = .height
myButton.cornerRadiusConstant = 0.0  // not used here, only used if roundingBasis is .constant
myButton.cornerRadiusFactor = 24.0

myButton.autoSizeTitleFont = true
myButton.titleFontBasis = .height
myButton.autoSizeTitleFontFactor = 2.7

myButton.borderColor = UIColor.red
myButton.borderAlpha = 1.0
myButton.borderWidth = 5.0

myButton.normalBkg = UIColor.yellow
myButton.normalBkgAlpha = 1.0
myButton.normalText = UIColor.blue
myButton.normalTextAlpha = 1.0

myButton.hiliteBdColor = UIColor.yellow
myButton.hiliteBdAlpha = 1.0
myButton.hiliteBdWidth = 5.0

myButton.hiliteBkg = UIColor.blue
myButton.hiliteBkgAlpha = 0.5

myButton.hiliteText = UIColor.yellow
myButton.hiliteTextAlpha = 1.0

myButton.disabledBdColor = UIColor.gray
myButton.disabledBdAlpha = 0.5
myButton.disabledBdWidth = 5.0

myButton.disabledBkgColor = UIColor.black
myButton.disabledBkgAlpha = 0.7
myButton.disabledText = UIColor.gray
myButton.disabledTextAlpha = 0.7

```

**Note** that the attributes `roundingBasis` and `titleFontBasis` are of enumeration type that is declared in `UIView+LengthCalculationBasis.swift` as follow:

```swift
@objc public enum LengthCalculationBasis: Int {
   case width = 1
   case height
   case shorterEdge
   case longerEdge
   case constant
}
```

## KNOWN ISSUES

There are no known issues currently.

## LICENSE

`SR66UIButton` is available under the [MIT License](LICENSE).

