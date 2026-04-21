# Bulk Image Import Guide for Imposter Game

## Image Import Methods

### Method 1: JSON with Image Paths (Recommended)
Create a JSON file that references image files on your device:

```json
{
  "image_categories": {
    "animals": {
      "images": [
        "lion.jpg",
        "tiger.png", 
        "elephant.jpg",
        "giraffe.png",
        "monkey.jpg"
      ],
      "folder": "animals"
    },
    "food": {
      "images": [
        "pizza.jpg",
        "burger.png",
        "pasta.jpg",
        "rice.jpg",
        "bread.jpg"
      ],
      "folder": "food"
    }
  }
}
```

### Method 2: ZIP File Import
Create a ZIP file with organized folders:

```
my_images.zip
|-- animals/
|   |-- lion.jpg
|   |-- tiger.png
|   |-- elephant.jpg
|-- food/
|   |-- pizza.jpg
|   |-- burger.jpg
|-- config.json (optional)
```

## Image Requirements

### Supported Formats
- **JPEG (.jpg, .jpeg)** - Recommended for photos
- **PNG (.png)** - Recommended for graphics with transparency
- **WebP (.webp)** - Modern format, smaller file size

### Image Specifications
- **Size**: 200x400 pixels (recommended)
- **File size**: Under 500KB per image (recommended)
- **Quality**: Clear and recognizable
- **Style**: Consistent within each category

### File Naming
- Use simple, descriptive names
- Avoid spaces (use underscores: `lion_king.jpg`)
- Use lowercase letters
- Keep names under 20 characters

## Setup Process

### Step 1: Organize Your Images
1. Create folders for each category
2. Place images in appropriate folders
3. Ensure images meet specifications above

### Step 2: Create Configuration File
Create a JSON file describing your categories:

```json
{
  "image_categories": {
    "animals": {
      "folder": "animals",
      "description": "Wild animals from around the world"
    },
    "food": {
      "folder": "food", 
      "description": "Common food items"
    }
  },
  "settings": {
    "auto_detect": true,
    "supported_formats": ["jpg", "jpeg", "png", "webp"]
  }
}
```

### Step 3: Prepare Import Package
Choose one of these options:

**Option A: Folder + JSON**
- Place images in folders
- Create JSON configuration file
- Import JSON file (app will find images in folders)

**Option B: ZIP Package**
- Create ZIP with organized folders
- Include optional config.json
- Import ZIP file directly

## Import Process

### Using the App
1. **Open Imposter Game**
2. **Go to Database Management**
3. **Switch to Images tab**
4. **Tap "Import Images"**
5. **Choose import method:**
   - Import JSON file
   - Import ZIP file
   - Import folder

### Import Results
The app will show:
- **Categories created**: Number of image categories added
- **Images imported**: Total images processed
- **Errors**: Any issues with specific images
- **Warnings**: Images skipped due to size/format issues

## Best Practices

### Image Quality
- Use high-quality, clear images
- Ensure subjects are easily recognizable
- Maintain consistent style within categories
- Test images on different screen sizes

### Organization
- Group similar images together
- Use logical category names
- Keep 5-20 images per category
- Avoid mixing different styles in one category

### Performance
- Optimize image file sizes
- Use appropriate dimensions
- Test import with small batches first
- Monitor app performance after import

## Troubleshooting

### Common Issues

**Images not appearing**
- Check file paths in JSON
- Verify image formats are supported
- Ensure images exist in specified locations

**Import errors**
- Validate JSON syntax
- Check folder permissions
- Verify image file sizes

**Performance issues**
- Reduce image file sizes
- Limit images per category
- Use appropriate dimensions

### Error Messages

**"Image not found"**
- Check file path in JSON
- Verify image file exists
- Check file permissions

**"Unsupported format"**
- Convert to JPG/PNG/WebP
- Check file extension
- Verify file integrity

**"File too large"**
- Compress image
- Reduce dimensions
- Optimize file size

## Sample Configurations

### Basic Animals Category
```json
{
  "image_categories": {
    "animals": {
      "folder": "animals",
      "images": [
        "lion.jpg",
        "tiger.png",
        "elephant.jpg",
        "giraffe.png",
        "monkey.jpg",
        "zebra.jpg",
        "bear.jpg",
        "wolf.jpg"
      ]
    }
  }
}
```

### Multiple Categories
```json
{
  "image_categories": {
    "animals": {
      "folder": "animals",
      "images": ["lion.jpg", "tiger.png", "elephant.jpg"]
    },
    "food": {
      "folder": "food", 
      "images": ["pizza.jpg", "burger.png", "pasta.jpg"]
    },
    "technology": {
      "folder": "tech",
      "images": ["phone.jpg", "laptop.png", "tablet.jpg"]
    }
  }
}
```

## Advanced Features

### Auto-Detection Mode
```json
{
  "settings": {
    "auto_detect": true,
    "base_folder": "my_images",
    "recursive": true
  }
}
```

### Custom Image Processing
```json
{
  "settings": {
    "resize_images": true,
    "max_width": 300,
    "max_height": 300,
    "quality": 80
  }
}
```

This system allows you to import hundreds of images organized by categories with a single import operation!
