import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class MiniatureFormWidget extends StatefulWidget {
  final Function(Map<String, dynamic>) onFormChanged;
  final Map<String, dynamic> initialData;

  const MiniatureFormWidget({
    super.key,
    required this.onFormChanged,
    this.initialData = const {},
  });

  @override
  State<MiniatureFormWidget> createState() => _MiniatureFormWidgetState();
}

class _MiniatureFormWidgetState extends State<MiniatureFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _unitNameController = TextEditingController();
  final _pointsCostController = TextEditingController();
  final _purchasePriceController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedFaction = 'Space Marines';
  String _selectedUnitType = 'Infantry';
  String _assemblyStatus = 'Unassembled';
  String _paintingStatus = 'Unpainted';
  double _paintingProgress = 0.0;
  int _qualityRating = 0;
  bool _addToWishlist = false;

  final List<String> _factions = [
    'Space Marines',
    'Chaos Space Marines',
    'Orks',
    'Aeldari',
    'Tyranids',
    'Necrons',
    'Imperial Guard',
    'T\'au Empire',
    'Death Guard',
    'Thousand Sons',
    'Other',
  ];

  final List<String> _unitTypes = [
    'Infantry',
    'Vehicle',
    'Monster',
    'Character',
    'Flyer',
    'Fortification',
    'Other',
  ];

  final List<String> _assemblyStatuses = [
    'Unassembled',
    'In Progress',
    'Complete',
  ];

  final List<String> _paintingStatuses = [
    'Unpainted',
    'Primed',
    'Base Colors',
    'Highlights',
    'Finished',
  ];

  @override
  void initState() {
    super.initState();
    _initializeForm();
  }

  @override
  void dispose() {
    _unitNameController.dispose();
    _pointsCostController.dispose();
    _purchasePriceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _initializeForm() {
    if (widget.initialData.isNotEmpty) {
      _unitNameController.text = widget.initialData['unitName'] ?? '';
      _selectedFaction = widget.initialData['faction'] ?? _selectedFaction;
      _selectedUnitType = widget.initialData['unitType'] ?? _selectedUnitType;
      _pointsCostController.text =
          widget.initialData['pointsCost']?.toString() ?? '';
      _purchasePriceController.text =
          widget.initialData['purchasePrice']?.toString() ?? '';
      _assemblyStatus = widget.initialData['assemblyStatus'] ?? _assemblyStatus;
      _paintingStatus = widget.initialData['paintingStatus'] ?? _paintingStatus;
      _paintingProgress = widget.initialData['paintingProgress']?.toDouble() ??
          _paintingProgress;
      _qualityRating = widget.initialData['qualityRating'] ?? _qualityRating;
      _addToWishlist = widget.initialData['addToWishlist'] ?? _addToWishlist;
      _notesController.text = widget.initialData['notes'] ?? '';
    }
    _notifyFormChanged();
  }

  void _notifyFormChanged() {
    final formData = {
      'unitName': _unitNameController.text,
      'faction': _selectedFaction,
      'unitType': _selectedUnitType,
      'pointsCost': int.tryParse(_pointsCostController.text) ?? 0,
      'purchasePrice': double.tryParse(_purchasePriceController.text) ?? 0.0,
      'assemblyStatus': _assemblyStatus,
      'paintingStatus': _paintingStatus,
      'paintingProgress': _paintingProgress,
      'qualityRating': _qualityRating,
      'addToWishlist': _addToWishlist,
      'notes': _notesController.text,
      'isValid': _formKey.currentState?.validate() ?? false,
    };
    widget.onFormChanged(formData);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('Unit Details'),
          SizedBox(height: 2.h),

          // Unit Name
          _buildUnitNameField(),
          SizedBox(height: 2.h),

          // Faction and Unit Type Row
          Row(
            children: [
              Expanded(child: _buildFactionDropdown()),
              SizedBox(width: 4.w),
              Expanded(child: _buildUnitTypeDropdown()),
            ],
          ),
          SizedBox(height: 2.h),

          // Points Cost and Purchase Price Row
          Row(
            children: [
              Expanded(child: _buildPointsCostField()),
              SizedBox(width: 4.w),
              Expanded(child: _buildPurchasePriceField()),
            ],
          ),
          SizedBox(height: 3.h),

          _buildSectionTitle('Status'),
          SizedBox(height: 2.h),

          // Assembly Status
          _buildAssemblyStatusSegmented(),
          SizedBox(height: 2.h),

          // Painting Status
          _buildPaintingStatusDropdown(),
          SizedBox(height: 2.h),

          // Painting Progress Slider
          _buildPaintingProgressSlider(),
          SizedBox(height: 2.h),

          // Quality Rating
          _buildQualityRating(),
          SizedBox(height: 3.h),

          _buildSectionTitle('Additional Options'),
          SizedBox(height: 2.h),

          // Add to Wishlist Toggle
          _buildWishlistToggle(),
          SizedBox(height: 2.h),

          // Notes Field
          _buildNotesField(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
        color: AppTheme.accentImperialGold,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildUnitNameField() {
    return TextFormField(
      controller: _unitNameController,
      decoration: InputDecoration(
        labelText: 'Unit Name *',
        hintText: 'e.g., Intercessor Squad',
        prefixIcon: CustomIconWidget(
          iconName: 'military_tech',
          color: AppTheme.accentImperialGold,
          size: 20,
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Unit name is required';
        }
        return null;
      },
      onChanged: (_) => _notifyFormChanged(),
    );
  }

  Widget _buildFactionDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedFaction,
      decoration: InputDecoration(
        labelText: 'Faction *',
        prefixIcon: CustomIconWidget(
          iconName: 'shield',
          color: AppTheme.accentImperialGold,
          size: 20,
        ),
      ),
      items: _factions.map((faction) {
        return DropdownMenuItem(
          value: faction,
          child: Text(
            faction,
            style: AppTheme.darkTheme.textTheme.bodyMedium,
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedFaction = value;
          });
          _notifyFormChanged();
        }
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Faction is required';
        }
        return null;
      },
    );
  }

  Widget _buildUnitTypeDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedUnitType,
      decoration: InputDecoration(
        labelText: 'Unit Type *',
        prefixIcon: CustomIconWidget(
          iconName: 'category',
          color: AppTheme.accentImperialGold,
          size: 20,
        ),
      ),
      items: _unitTypes.map((type) {
        return DropdownMenuItem(
          value: type,
          child: Text(
            type,
            style: AppTheme.darkTheme.textTheme.bodyMedium,
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedUnitType = value;
          });
          _notifyFormChanged();
        }
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Unit type is required';
        }
        return null;
      },
    );
  }

  Widget _buildPointsCostField() {
    return TextFormField(
      controller: _pointsCostController,
      decoration: InputDecoration(
        labelText: 'Points Cost',
        hintText: '100',
        prefixIcon: CustomIconWidget(
          iconName: 'stars',
          color: AppTheme.accentImperialGold,
          size: 20,
        ),
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value != null && value.isNotEmpty) {
          final points = int.tryParse(value);
          if (points == null || points < 0) {
            return 'Enter valid points';
          }
        }
        return null;
      },
      onChanged: (_) => _notifyFormChanged(),
    );
  }

  Widget _buildPurchasePriceField() {
    return TextFormField(
      controller: _purchasePriceController,
      decoration: InputDecoration(
        labelText: 'Purchase Price',
        hintText: '\$50.00',
        prefixIcon: CustomIconWidget(
          iconName: 'attach_money',
          color: AppTheme.accentImperialGold,
          size: 20,
        ),
      ),
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      validator: (value) {
        if (value != null && value.isNotEmpty) {
          final price = double.tryParse(value);
          if (price == null || price < 0) {
            return 'Enter valid price';
          }
        }
        return null;
      },
      onChanged: (_) => _notifyFormChanged(),
    );
  }

  Widget _buildAssemblyStatusSegmented() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Assembly Status',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        SizedBox(height: 1.h),
        Container(
          padding: EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: _assemblyStatuses.map((status) {
              final isSelected = _assemblyStatus == status;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _assemblyStatus = status;
                    });
                    _notifyFormChanged();
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppTheme.accentImperialGold
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      status,
                      textAlign: TextAlign.center,
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: isSelected
                            ? AppTheme.primaryObsidian
                            : AppTheme.textSecondary,
                        fontWeight:
                            isSelected ? FontWeight.w500 : FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPaintingStatusDropdown() {
    return DropdownButtonFormField<String>(
      value: _paintingStatus,
      decoration: InputDecoration(
        labelText: 'Painting Status',
        prefixIcon: CustomIconWidget(
          iconName: 'palette',
          color: AppTheme.accentImperialGold,
          size: 20,
        ),
      ),
      items: _paintingStatuses.map((status) {
        return DropdownMenuItem(
          value: status,
          child: Text(
            status,
            style: AppTheme.darkTheme.textTheme.bodyMedium,
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _paintingStatus = value;
          });
          _notifyFormChanged();
        }
      },
    );
  }

  Widget _buildPaintingProgressSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Painting Progress',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
            Text(
              '${(_paintingProgress * 100).round()}%',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.accentImperialGold,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppTheme.accentImperialGold,
            thumbColor: AppTheme.accentImperialGold,
            overlayColor: AppTheme.accentImperialGold.withValues(alpha: 0.2),
            inactiveTrackColor: AppTheme.surfaceVariant,
          ),
          child: Slider(
            value: _paintingProgress,
            onChanged: (value) {
              setState(() {
                _paintingProgress = value;
              });
              _notifyFormChanged();
            },
            divisions: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildQualityRating() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quality Rating',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        SizedBox(height: 1.h),
        Row(
          children: List.generate(5, (index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  _qualityRating = index + 1;
                });
                _notifyFormChanged();
              },
              child: Padding(
                padding: EdgeInsets.only(right: 1.w),
                child: CustomIconWidget(
                  iconName: index < _qualityRating ? 'star' : 'star_border',
                  color: index < _qualityRating
                      ? AppTheme.accentImperialGold
                      : AppTheme.textTertiary,
                  size: 28,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildWishlistToggle() {
    return Row(
      children: [
        Switch(
          value: _addToWishlist,
          onChanged: (value) {
            setState(() {
              _addToWishlist = value;
            });
            _notifyFormChanged();
          },
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Text(
            'Add to Wishlist',
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotesField() {
    return TextFormField(
      controller: _notesController,
      decoration: InputDecoration(
        labelText: 'Notes',
        hintText: 'Additional details, conversion notes, etc.',
        prefixIcon: CustomIconWidget(
          iconName: 'note_alt',
          color: AppTheme.accentImperialGold,
          size: 20,
        ),
      ),
      maxLines: 3,
      onChanged: (_) => _notifyFormChanged(),
    );
  }
}
