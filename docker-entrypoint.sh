#!/bin/bash
# Docker entrypoint script for trame-slicer

set -e

echo "=================================================="
echo "  trame-slicer Docker Container"
echo "=================================================="
echo ""
echo "Environment:"
echo "  VTK_USE_OFFSCREEN: $VTK_USE_OFFSCREEN"
echo "  Python: $(python --version)"
echo ""

# Test VTK offscreen rendering
echo "Testing VTK offscreen rendering..."
python -c "import vtk; rw = vtk.vtkRenderWindow(); rw.SetOffScreenRendering(1); print('✓ VTK offscreen works')" || echo "⚠️ VTK offscreen test failed"

echo ""
echo "Starting application..."
echo "=================================================="
echo ""

# Execute the command passed to docker run
exec "$@"

