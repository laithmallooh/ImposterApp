# Imposter Party - Database Management Guide

## Overview
This guide explains how to add and manage words and images in the Imposter Party game database.

## Current Database Structure

### Tables
1. **categories** - Stores game categories (animals, food, countries, etc.)
2. **word_items** - Stores individual words for each category
3. **image_items** - Stores image paths for each category
4. **settings** - Stores app settings
5. **stats** - Stores game statistics

## Method 1: Using the In-App Data Management

### Adding Words via App
1. Open the app
2. Go to "Manage Database" from the home screen
3. Select the "Words" tab
4. Click "Add Category" to create a new category or expand an existing one
5. In the category expansion, type new words in the text field
6. Click the "+" button to add each word
7. Words are saved automatically

### Adding Images via App
1. Open the app
2. Go to "Manage Database" from the home screen
3. Select the "Images" tab
4. Click "Add Category" to create a new category or expand an existing one
5. Click "Add image from gallery"
6. Select images from your device's gallery
7. Images are saved automatically

## Method 2: Modifying Default JSON Files

### Adding Words to Default Database
Edit `assets/data/default_words_ar.json`:

```json
{
  "existing_category": ["existing_word1", "existing_word2"],
  "new_category": ["word1", "word2", "word3", "word4", "word5"],
  "another_new_category": ["item1", "item2", "item3"]
}
```

### Adding Images to Default Database
Edit `assets/data/default_images_manifest.json`:

```json
{
  "existing_category": ["existing_image1", "existing_image2"],
  "new_category": ["image1", "image2", "image3", "image4", "image5"],
  "another_new_category": ["img1", "img2", "img3"]
}
```

**Important**: For images, you need to:
1. Add image files to `assets/images/placeholders/` folder
2. Reference the filenames in the JSON file
3. Update `pubspec.yaml` to include the new image assets

## Method 3: Adding Placeholder Images

### Step 1: Create Image Files
1. Create or download images (PNG/JPG format)
2. Resize images to reasonable size (200x200 to 400x400 pixels)
3. Save images to `assets/images/placeholders/` folder
4. Use descriptive names (e.g., "lion.png", "pizza.png")

### Step 2: Update pubspec.yaml
Add your new images to the assets section:

```yaml
flutter:
  assets:
    - assets/data/default_words_ar.json
    - assets/data/default_images_manifest.json
    - assets/images/placeholders/lion.png
    - assets/images/placeholders/pizza.png
    - assets/images/placeholders/your_new_image.png
    - assets/audio/
    - assets/data/
```

### Step 3: Update JSON Manifest
Add your new images to `assets/data/default_images_manifest.json`:

```json
{
  "animals": ["lion.png", "tiger.png", "elephant.png"],
  "food": ["pizza.png", "burger.png", "sushi.png"],
  "your_new_category": ["image1.png", "image2.png"]
}
```

## Recommended Content Amount

### Words per Category
- **Minimum**: 20 words per category
- **Recommended**: 50+ words per category
- **Good variety**: Mix of common and less common items

### Images per Category
- **Minimum**: 10 images per category
- **Recommended**: 20+ images per category
- **Good quality**: Clear, recognizable images

## Category Ideas

### Existing Categories
- Animals ( animales)
- Food ( foods)
- Countries ( countries)
- Jobs ( jobs)
- Sports ( sports)
- Movies ( movies)
- Famous People ( celebrities)
- Objects ( objects)
- Flags ( flags)
- Logos ( logos)
- Fruits ( fruits)

### New Category Suggestions
- **Technology**: "computer", "phone", "robot", "internet", "software"
- **Nature**: "mountain", "ocean", "forest", "desert", "river"
- **Transportation**: "car", "airplane", "train", "bicycle", "ship"
- **Clothing**: "shirt", "pants", "dress", "shoes", "hat"
- **Buildings**: "house", "school", "hospital", "mosque", "castle"
- **Emotions**: "happy", "sad", "angry", "surprised", "scared"

## Best Practices

### For Words
1. **Use simple, common words** that most players know
2. **Avoid complex or technical terms**
3. **Include both singular and plural forms** when appropriate
4. **Use Arabic words** for Arabic-speaking players
5. **Keep words relatively short** (2-3 syllables ideal)

### For Images
1. **Use clear, high-quality images**
2. **Ensure images are easily recognizable**
3. **Use consistent style** within categories
4. **Avoid text-heavy images**
5. **Test images on different screen sizes**

## Database Reset

If you want to reset the database to default values:

1. **Clear app data** (Android Settings > Apps > Imposter Party > Storage > Clear Data)
2. **Or uninstall and reinstall** the app
3. **Database will be recreated** with default values from JSON files

## Troubleshooting

### Words Not Showing
1. Check JSON syntax (use online JSON validator)
2. Ensure file is saved in UTF-8 encoding
3. Restart app after changes
4. Check console for error messages

### Images Not Showing
1. Verify image paths in JSON match actual files
2. Ensure images are added to pubspec.yaml
3. Check image formats (PNG/JPG recommended)
4. Restart app after changes

### Database Issues
1. Clear app data and restart
2. Check for duplicate category names
3. Verify all required fields are filled
4. Check for special characters in names

## Bulk Import

For large amounts of content, consider:

1. **Use spreadsheet software** to organize your content
2. **Export to JSON format**
3. **Validate JSON syntax** before importing
4. **Test with small batches** first

## Support

If you encounter issues:
1. Check the console logs in Android Studio
2. Verify JSON file syntax
3. Ensure all assets are properly referenced
4. Test on different devices/sizes

---

**Happy Gaming!** Enjoy expanding your Imposter Party content library!
