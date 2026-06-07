import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/app_state.dart';
import '../models/artwork.dart';
import '../theme/app_theme.dart';
import '../widgets/gallery_image.dart';

/// Lets the user place an offer on an artwork. The offer is stored locally in
/// [AppState] and a confirmation snackbar is shown on success.
class OfferScreen extends StatefulWidget {
  final Artwork artwork;

  const OfferScreen({super.key, required this.artwork});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final amount = double.parse(_amountController.text.trim());
    AppStateScope.of(context)
        .submitOffer(widget.artwork, amount, _messageController.text.trim());

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primary,
          content: Text(
            'Offer of \$${amount.toStringAsFixed(0)} submitted for '
            '"${widget.artwork.title}".',
          ),
        ),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final artwork = widget.artwork;

    return Scaffold(
      appBar: AppBar(title: const Text('Make an Offer')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              // Artwork preview
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: GalleryImage(
                        url: artwork.imageUrl,
                        width: 72,
                        height: 72,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(artwork.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium),
                          Text(artwork.artistName,
                              style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 4),
                          Text(artwork.priceRange,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontSize: 14)),
                          Text(artwork.priceRangeInr,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text('Your offer', style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                decoration: const InputDecoration(
                  hintText: 'Enter amount',
                  prefixText: '\$ ',
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return 'Please enter an offer amount';
                  final amount = double.tryParse(text);
                  if (amount == null || amount <= 0) {
                    return 'Enter a valid amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Message (optional)', style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              TextFormField(
                controller: _messageController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Add a note for the gallery…',
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Submit Offer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
