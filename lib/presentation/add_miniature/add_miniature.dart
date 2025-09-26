import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/barcode_scanner_widget.dart';
import './widgets/camera_widget.dart';
import './widgets/miniature_form_widget.dart';
import './widgets/photo_gallery_widget.dart';

class AddMiniature extends StatefulWidget {
  const AddMiniature({super.key});

  @override
  State<AddMiniature> createState() => _AddMiniatureState();
}

class _AddMiniatureState extends State<AddMiniature> {
  final ScrollController _scrollController = ScrollController();

  // Form data
  Map<String, dynamic> _formData = {};
  List<String> _capturedPhotos = [];
  bool _isFormValid = false;
  bool _isSaving = false;
  bool _showBarcodeScanner = false;

  // Mock Games Workshop database for auto-complete
  final List<Map<String, dynamic>> _gamesWorkshopDatabase = [
    {
      'name': 'Primaris Intercessors',
      'faction': 'Space Marines',
      'unitType': 'Infantry',
      'pointsCost': 100,
      'barcode': '5011921156740',
    },
    {
      'name': 'Chaos Space Marines',
      'faction': 'Chaos Space Marines',
      'unitType': 'Infantry',
      'pointsCost': 90,
      'barcode': '5011921156757',
    },
    {
      'name': 'Ork Boyz',
      'faction': 'Orks',
      'unitType': 'Infantry',
      'pointsCost': 80,
      'barcode': '5011921156764',
    },
    {
      'name': 'Aeldari Guardians',
      'faction': 'Aeldari',
      'unitType': 'Infantry',
      'pointsCost': 85,
      'barcode': '5011921156771',
    },
    {
      'name': 'Tyranid Warriors',
      'faction': 'Tyranids',
      'unitType': 'Infantry',
      'pointsCost': 120,
      'barcode': '5011921156788',
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onPhotoTaken(String photoPath) {
    setState(() {
      _capturedPhotos.add(photoPath);
    });
    HapticFeedback.lightImpact();
  }

  void _onPhotosChanged(List<String> photos) {
    setState(() {
      _capturedPhotos = photos;
    });
  }

  void _onFormChanged(Map<String, dynamic> formData) {
    setState(() {
      _formData = formData;
      _isFormValid = formData['isValid'] == true &&
          formData['unitName']?.toString().trim().isNotEmpty == true;
    });
  }

  void _onBarcodeScanned(String barcode) {
    // Find matching product in database
    final product = _gamesWorkshopDatabase.firstWhere(
      (item) => item['barcode'] == barcode,
      orElse: () => {},
    );

    if (product.isNotEmpty) {
      // Auto-populate form with scanned product data
      setState(() {
        _formData = {
          ..._formData,
          'unitName': product['name'],
          'faction': product['faction'],
          'unitType': product['unitType'],
          'pointsCost': product['pointsCost'],
        };
        _showBarcodeScanner = false;
      });

      HapticFeedback.mediumImpact();
      _showSuccessSnackBar('Product found: ${product['name']}');
    } else {
      _showErrorSnackBar('Product not found in database');
    }
  }

  Future<void> _saveMiniature() async {
    if (!_isFormValid) {
      _showErrorSnackBar('Please fill in all required fields');
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      // Simulate API call
      await Future.delayed(Duration(seconds: 2));

      // Create miniature data
      final miniatureData = {
        ..._formData,
        'photos': _capturedPhotos,
        'dateAdded': DateTime.now().toIso8601String(),
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
      };

      HapticFeedback.mediumImpact();
      _showSuccessDialog();
    } catch (e) {
      _showErrorSnackBar('Failed to save miniature. Please try again.');
    } finally {
      setState(() {
        _isSaving = false;
      });
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.dialogBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: AppTheme.successForest,
              size: 24,
            ),
            SizedBox(width: 3.w),
            Text(
              'Success!',
              style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                color: AppTheme.textPrimary,
              ),
            ),
          ],
        ),
        content: Text(
          'Your miniature has been added to your collection.',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _resetForm();
            },
            child: Text('Add Another'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pushReplacementNamed(context, '/collection-dashboard');
            },
            child: Text('View Collection'),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    setState(() {
      _formData = {};
      _capturedPhotos = [];
      _isFormValid = false;
    });
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: AppTheme.successForest,
              size: 20,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                message,
                style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.secondaryElevated,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CustomIconWidget(
              iconName: 'error',
              color: AppTheme.errorCrimson,
              size: 20,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                message,
                style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.secondaryElevated,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryObsidian,
      body: Stack(
        children: [
          // Main Content
          SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    padding: EdgeInsets.all(4.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Camera Widget
                        CameraWidget(
                          onPhotoTaken: _onPhotoTaken,
                        ),
                        SizedBox(height: 3.h),

                        // Barcode Scanner Button
                        BarcodeButton(
                          onPressed: () {
                            setState(() {
                              _showBarcodeScanner = true;
                            });
                          },
                        ),
                        SizedBox(height: 3.h),

                        // Form
                        MiniatureFormWidget(
                          onFormChanged: _onFormChanged,
                          initialData: _formData,
                        ),
                        SizedBox(height: 3.h),

                        // Photo Gallery
                        PhotoGalleryWidget(
                          photos: _capturedPhotos,
                          onPhotosChanged: _onPhotosChanged,
                          onPhotoAdded: _onPhotoTaken,
                        ),
                        SizedBox(height: 10.h), // Space for FAB
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Barcode Scanner Overlay
          if (_showBarcodeScanner)
            BarcodeScannerWidget(
              onBarcodeScanned: _onBarcodeScanned,
              onClose: () {
                setState(() {
                  _showBarcodeScanner = false;
                });
              },
            ),

          // Save Button
          Positioned(
            bottom: 3.h,
            left: 4.w,
            right: 4.w,
            child: _buildSaveButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.primaryObsidian,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Cancel Button
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ),

          // Title
          Text(
            'Add Miniature',
            style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),

          // Save Button (Header)
          TextButton(
            onPressed: _isFormValid && !_isSaving ? _saveMiniature : null,
            child: Text(
              'Save',
              style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                color: _isFormValid && !_isSaving
                    ? AppTheme.accentImperialGold
                    : AppTheme.textTertiary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _isFormValid && !_isSaving ? _saveMiniature : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: _isFormValid && !_isSaving
              ? AppTheme.accentImperialGold
              : AppTheme.surfaceVariant,
          foregroundColor: _isFormValid && !_isSaving
              ? AppTheme.primaryObsidian
              : AppTheme.textTertiary,
          elevation: _isFormValid && !_isSaving ? 4 : 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: _isSaving
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryObsidian,
                      ),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'Saving...',
                    style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'save',
                    color: _isFormValid && !_isSaving
                        ? AppTheme.primaryObsidian
                        : AppTheme.textTertiary,
                    size: 20,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'Save to Collection',
                    style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
