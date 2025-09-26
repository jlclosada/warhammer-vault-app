import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class MarketplaceFilterBottomSheet extends StatefulWidget {
  final Map<String, dynamic> currentFilters;
  final Function(Map<String, dynamic>) onFiltersChanged;

  const MarketplaceFilterBottomSheet({
    super.key,
    required this.currentFilters,
    required this.onFiltersChanged,
  });

  @override
  State<MarketplaceFilterBottomSheet> createState() =>
      _MarketplaceFilterBottomSheetState();
}

class _MarketplaceFilterBottomSheetState
    extends State<MarketplaceFilterBottomSheet> {
  late Map<String, dynamic> _filters;
  final ScrollController _scrollController = ScrollController();

  final List<String> _factions = [
    'Space Marines',
    'Chaos',
    'Orks',
    'Eldar',
    'Tyranids',
    'Imperial Guard',
    'Tau Empire',
    'Necrons',
    'Dark Eldar',
    'Blood Angels',
    'Ultramarines'
  ];

  final List<String> _conditions = ['New', 'Excellent', 'Good', 'Fair', 'Poor'];

  final List<Map<String, dynamic>> _priceRanges = [
    {'label': 'Under \$25', 'min': 0, 'max': 25},
    {'label': '\$25 - \$50', 'min': 25, 'max': 50},
    {'label': '\$50 - \$100', 'min': 50, 'max': 100},
    {'label': '\$100 - \$200', 'min': 100, 'max': 200},
    {'label': 'Over \$200', 'min': 200, 'max': 999999},
  ];

  @override
  void initState() {
    super.initState();
    _filters = Map<String, dynamic>.from(widget.currentFilters);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 85.h,
      margin: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildHeader(theme),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  _buildFactionFilter(theme),
                  _buildConditionFilter(theme),
                  _buildPriceRangeFilter(theme),
                  _buildLocationFilter(theme),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
          _buildActionButtons(theme),
        ],
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 10.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.outline.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'tune',
                size: 24,
                color: theme.colorScheme.primary,
              ),
              SizedBox(width: 3.w),
              Text(
                'Filter Listings',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: _clearAllFilters,
                child: Text(
                  'Clear All',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFactionFilter(ThemeData theme) {
    return _buildFilterSection(
      theme,
      'Faction',
      'shield',
      Column(
        children: _factions.map((faction) {
          final isSelected =
              (_filters['factions'] as List<String>? ?? []).contains(faction);
          return _buildCheckboxTile(
            theme,
            faction,
            isSelected,
            (value) => _toggleFaction(faction),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildConditionFilter(ThemeData theme) {
    return _buildFilterSection(
      theme,
      'Condition',
      'grade',
      Column(
        children: _conditions.map((condition) {
          final isSelected = (_filters['conditions'] as List<String>? ?? [])
              .contains(condition);
          return _buildCheckboxTile(
            theme,
            condition,
            isSelected,
            (value) => _toggleCondition(condition),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPriceRangeFilter(ThemeData theme) {
    return _buildFilterSection(
      theme,
      'Price Range',
      'attach_money',
      Column(
        children: _priceRanges.map((range) {
          final isSelected = _filters['priceRange'] == range;
          return _buildRadioTile(
            theme,
            range['label'] as String,
            isSelected,
            () => _setPriceRange(range),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLocationFilter(ThemeData theme) {
    return _buildFilterSection(
      theme,
      'Location',
      'location_on',
      Column(
        children: [
          _buildSliderTile(
            theme,
            'Distance',
            '${(_filters['maxDistance'] ?? 50).round()} km',
            (_filters['maxDistance'] ?? 50).toDouble(),
            0,
            200,
            (value) {
              setState(() {
                _filters['maxDistance'] = value;
              });
            },
          ),
          _buildCheckboxTile(
            theme,
            'Local Pickup Only',
            _filters['localPickupOnly'] ?? false,
            (value) {
              setState(() {
                _filters['localPickupOnly'] = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(
    ThemeData theme,
    String title,
    String iconName,
    Widget content,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        leading: CustomIconWidget(
          iconName: iconName,
          size: 20,
          color: theme.colorScheme.primary,
        ),
        title: Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(3.w),
            child: content,
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxTile(
    ThemeData theme,
    String title,
    bool isSelected,
    Function(bool?) onChanged,
  ) {
    return CheckboxListTile(
      title: Text(
        title,
        style: theme.textTheme.bodyMedium,
      ),
      value: isSelected,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      dense: true,
    );
  }

  Widget _buildRadioTile(
    ThemeData theme,
    String title,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return RadioListTile<bool>(
      title: Text(
        title,
        style: theme.textTheme.bodyMedium,
      ),
      value: true,
      groupValue: isSelected,
      onChanged: (_) => onTap(),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      dense: true,
    );
  }

  Widget _buildSliderTile(
    ThemeData theme,
    String title,
    String value,
    double currentValue,
    double min,
    double max,
    Function(double) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        Slider(
          value: currentValue,
          min: min,
          max: max,
          divisions: ((max - min) / 10).round(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildActionButtons(ThemeData theme) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                side: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.5),
                ),
              ),
              child: Text(
                'Cancel',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                widget.onFiltersChanged(_filters);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
              ),
              child: Text(
                'Apply Filters',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleFaction(String faction) {
    setState(() {
      final factions = (_filters['factions'] as List<String>? ?? []);
      if (factions.contains(faction)) {
        factions.remove(faction);
      } else {
        factions.add(faction);
      }
      _filters['factions'] = factions;
    });
  }

  void _toggleCondition(String condition) {
    setState(() {
      final conditions = (_filters['conditions'] as List<String>? ?? []);
      if (conditions.contains(condition)) {
        conditions.remove(condition);
      } else {
        conditions.add(condition);
      }
      _filters['conditions'] = conditions;
    });
  }

  void _setPriceRange(Map<String, dynamic> range) {
    setState(() {
      _filters['priceRange'] = range;
    });
  }

  void _clearAllFilters() {
    setState(() {
      _filters = {
        'factions': <String>[],
        'conditions': <String>[],
        'priceRange': null,
        'maxDistance': 50.0,
        'localPickupOnly': false,
      };
    });
    HapticFeedback.lightImpact();
  }
}
