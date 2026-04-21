# Bulk Import Guide for Imposter Game

## JSON Format for Bulk Import

You can create a JSON file to import multiple categories and words at once. Here's the format:

### Words Import Format
```json
{
  "categories": {
    "animals": ["lion", "tiger", "elephant", "giraffe", "monkey"],
    "food": ["pizza", "burger", "pasta", "rice", "bread"],
    "technology": ["computer", "phone", "tablet", "laptop", "mouse"],
    "sports": ["football", "basketball", "tennis", "swimming", "running"]
  }
}
```

### Images Import Format
```json
{
  "image_categories": {
    "animals": {
      "folder": "animals",
      "images": ["lion.jpg", "tiger.png", "elephant.jpg", "giraffe.jpg"],
      "description": "Wild animals from around the world"
    },
    "food": {
      "folder": "food",
      "images": ["pizza.jpg", "burger.png", "pasta.jpg", "rice.jpg"],
      "description": "Common food items"
    }
  }
}
```

### Combined Words and Images
```json
{
  "categories": {
    "animals": ["lion", "tiger", "elephant", "giraffe", "monkey"],
    "food": ["pizza", "burger", "pasta", "rice", "bread"]
  },
  "image_categories": {
    "animals": {
      "folder": "animals",
      "images": ["lion.jpg", "tiger.png", "elephant.jpg"]
    },
    "food": {
      "folder": "food",
      "images": ["pizza.jpg", "burger.png", "pasta.jpg"]
    }
  }
}
```

### Advanced Format (with metadata)
```json
{
  "categories": {
    "animals": {
      "words": ["lion", "tiger", "elephant", "giraffe", "monkey"],
      "description": "Wild animals from around the world"
    },
    "food": {
      "words": ["pizza", "burger", "pasta", "rice", "bread"],
      "description": "Common food items"
    }
  }
}
```

## How to Create Your JSON File

1. **Use any text editor** (Notepad, VS Code, etc.)
2. **Save as .json file** (e.g., `my_words.json`)
3. **Follow the format above**
4. **Use Arabic or English words** as needed

## Sample Files

### Arabic Words Example
```json
{
  "categories": {
    "animals": ["lion", "tiger", "elephant", "giraffe", "monkey", "wolf", "fox", "bear"],
    "food": ["pizza", "burger", "pasta", "rice", "bread", "cheese", "egg", "chicken"],
    "technology": ["computer", "phone", "tablet", "laptop", "mouse", "keyboard", "monitor"],
    "sports": ["football", "basketball", "tennis", "swimming", "running", "cycling", "boxing"],
    "colors": ["red", "blue", "green", "yellow", "orange", "purple", "pink", "brown"]
  }
}
```

### Mixed Language Example
```json
{
  "categories": {
    "animals": ["lion", "tiger", "elephant", "giraffe", "monkey"],
    "food": ["pizza", "burger", "pasta", "rice", "bread"],
    "technology": ["computer", "phone", "tablet", "laptop", "mouse"],
    "sports": ["football", "basketball", "tennis", "swimming", "running"],
    "colors": ["red", "blue", "green", "yellow", "orange", "purple", "pink", "brown"]
  }
}
```

## Import Process

### For Words
1. **Open the app** on your device
2. **Go to "Database Management"**
3. **Switch to "Words" tab**
4. **Tap "Import JSON"** button
5. **Select your JSON file** from device storage
6. **Review import results** (categories and words added)

### For Images
1. **Open the app** on your device
2. **Go to "Database Management"**
3. **Switch to "Images" tab**
4. **Choose import method:**
   - **Import JSON**: Select JSON file with image paths
   - **Import Folder**: Select folder with subdirectories
   - **Import ZIP**: Select ZIP file with organized images
5. **Review import results** (categories and images added)

## Image Import Methods

### Method 1: JSON with Image Paths
Create folders for your images and reference them in JSON:

```
my_game/
|-- animals/
|   |-- lion.jpg
|   |-- tiger.png
|   |-- elephant.jpg
|-- food/
|   |-- pizza.jpg
|   |-- burger.jpg
|-- config.json
```

### Method 2: Folder Import
Organize images in subdirectories and import the entire folder:

```
my_images/
|-- animals/
|   |-- lion.jpg
|   |-- tiger.png
|-- food/
|   |-- pizza.jpg
|   |-- burger.jpg
|-- technology/
|   |-- phone.jpg
|   |-- laptop.jpg
```

### Method 3: ZIP Import
Create a ZIP file with organized folders and import directly.

## Image Requirements

### Supported Formats
- **JPEG (.jpg, .jpeg)** - Recommended for photos
- **PNG (.png)** - Recommended for graphics
- **WebP (.webp)** - Modern format, smaller files

### Specifications
- **Size**: 200-400 pixels (recommended)
- **File size**: Under 500KB per image
- **Quality**: Clear and recognizable
- **Style**: Consistent within categories

## Best Practices

1. **Keep category names short** (1-2 words maximum)
2. **Use 5-20 words per category** for optimal gameplay
3. **Use simple, common words** that players know
4. **Avoid special characters** in category names
5. **Test with small batches** first (2-3 categories)
6. **Backup your data** before large imports

## Excel/CSV to JSON Conversion

You can create your content in Excel/CSV and convert to JSON:

### Excel Format
| Category | Word |
|----------|------|
| animals  | lion |
| animals  | tiger |
| food     | pizza |
| food     | burger |

### Convert to JSON
Use online tools or scripts to convert CSV to the JSON format shown above.

## Error Handling

The import will show:
- **Success**: Number of categories and words imported
- **Errors**: Any issues with specific categories or words
- **Warnings**: Items that were skipped

Common errors:
- Invalid JSON syntax
- Empty category names
- Empty word lists
- Duplicate categories (will be skipped)
