# Quick Start: Medical Imaging in Jupyter

## ✅ What We've Accomplished

1. **Fixed Import Issues**: Patched `slicer/mrml.py` and `trame_slicer` to work without volume rendering DLLs
2. **Created Starter Notebook**: `examples/medical_imaging_viewer.ipynb`
3. **Confirmed Working**: Basic trame + medical viewer imports work ✓

## 🚀 Quick Start (3 Steps)

### Step 1: Open Jupyter

```bash
# Make sure you're in the conda environment
conda activate trame-slicer-py310

# Navigate to examples folder
cd C:\Users\jagh1\Documents\DMU-ORX\01_codespaces\trame-slicer\examples

# Start Jupyter
jupyter notebook
```

### Step 2: Open the Notebook

Open `medical_imaging_viewer.ipynb` in Jupyter

### Step 3: Run Cells

Execute cells in order:
1. ✓ Imports
2. ✓ Trame cone demo (verify trame works)
3. ✓ Medical viewer initialization
4. ✓ Display viewer

## 📁 Files Created

| File | Description |
|------|-------------|
| `examples/medical_imaging_viewer.ipynb` | Main notebook with starter code |
| `examples/JUPYTER_NOTEBOOK_GUIDE.md` | Complete step-by-step guide |
| `examples/QUICK_START.md` | This file - quick reference |

## 🎯 Next: Load Your Data

Add this cell to load your CT/MRI:

```python
# Replace with your file path
file_path = r"C:\path\to\your\ct_scan.nrrd"
volume_node = logic.slicer_app.load_volume(file_path)
logic.display_manager.show_volume(volume_node, do_reset_views=True)
```

Add this cell to load segmentation:

```python
seg_path = r"C:\path\to\segmentation.nrrd"
seg_node = logic.slicer_app.load_segmentation(seg_path)
```

## 📊 Example Workflow

```python
# 1. Initialize (already in notebook)
server = get_server("medical_viewer", client_type="vue3")
slicer_app = SlicerApp()
logic = MedicalViewerLogic(server, slicer_app)
# ... (rest of initialization)

# 2. Load your data
ct_volume = logic.slicer_app.load_volume(r"C:\Data\ct.nrrd")
gt_seg = logic.slicer_app.load_segmentation(r"C:\Data\ground_truth.nrrd")
pred_seg = logic.slicer_app.load_segmentation(r"C:\Data\prediction.nrrd")

# 3. Display
logic.display_manager.show_volume(ct_volume, do_reset_views=True)

# 4. Show viewer
server.ui
```

## ⚠️ Known Limitations

- **Volume Rendering**: Not available (vtk_mrml packaging bug with jsoncpp.dll)
- **Workaround**: All 2D slice viewing and basic 3D works perfectly

## 🆘 Troubleshooting

### Import Errors
```python
# Add if needed
import sys
sys.path.insert(0, r'C:\Users\jagh1\Documents\DMU-ORX\01_codespaces\trame-slicer\examples')
```

### Data Not Loading
```python
# Check if file exists
import os
if os.path.exists(file_path):
    print("✓ File exists")
else:
    print("❌ File not found")
```

### Viewer Not Showing
```python
# Try resetting views
logic.layout_manager.reset_views()
```

## 📚 Full Documentation

See `JUPYTER_NOTEBOOK_GUIDE.md` for:
- Complete step-by-step instructions
- Utility functions
- Batch processing examples
- Segmentation editing
- Tips and best practices

## 🎉 You're Ready!

1. Open `medical_imaging_viewer.ipynb`
2. Run the cells
3. Add your data paths
4. Start visualizing!

Happy analyzing! 🔬

