import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';

class ActionRowOrFilter extends StatefulWidget {
  const ActionRowOrFilter({
    required this.controller,
    required this.onOpenMenu,
    required this.now,
    super.key,
  });

  final OverviewController controller;

  /// The clock, for the date picker.
  final DateTime Function() now;
  final VoidCallback onOpenMenu;

  @override
  State<ActionRowOrFilter> createState() => _ActionRowOrFilterState();
}

class _ActionRowOrFilterState extends State<ActionRowOrFilter>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _searchWidthAnimation;
  late Animation<double> _searchOpacityAnimation;
  late Animation<double> _actionsOpacityAnimation;

  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  OverviewController get controller => widget.controller;
  late bool _searchOpen;

  @override
  void initState() {
    super.initState();
    _searchOpen = controller.state.value.searchOpen;
    controller.state.addListener(_followSearch);

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );

    _searchWidthAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutQuint),
    );

    _searchOpacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 1, curve: Curves.easeInOut),
      ),
    );

    _actionsOpacityAnimation = Tween<double>(begin: 1, end: 0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0, 0.7, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    controller.state.removeListener(_followSearch);
    _animationController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  /// Animates when search opens or closes, whoever changed it (the buttons
  /// or a back gesture). Closing also drops the query from state.
  void _followSearch() {
    final open = controller.state.value.searchOpen;
    if (open == _searchOpen) return;
    _searchOpen = open;

    if (open) {
      _animationController.forward();
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) _searchFocusNode.requestFocus();
      });
    } else {
      _animationController.reverse();
      _searchFocusNode.unfocus();
      _searchController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Action buttons row (options and date picker)
              SelectedBuilder<OverviewState, bool>(
                valueListenable: controller.state,
                selector: (state) => state.searchOpen,
                builder: (context, activated, child) {
                  return IgnorePointer(
                    ignoring: activated,
                    child: child,
                  );
                },
                child: Opacity(
                  opacity: _actionsOpacityAnimation.value,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left side: Options menu with material icon
                      _ActionButton(
                        // more_vert, not menu: Android keeps ☰ for a
                        // navigation drawer; this opens options.
                        icon: Icons.more_vert,
                        label: l10n.overviewOptionsMenuLabel,
                        onTap: widget.onOpenMenu,
                      ),

                      // Right side: Date picker with nice animation
                      Row(
                        children: [
                          DatePickerButton(
                            controller: controller,
                            now: widget.now,
                          ),
                          const SizedBox(width: 8),
                          _SearchToggleButton(
                            onTap: controller.openSearch,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Search field with width animation
              if (_searchWidthAnimation.value > 0)
                Positioned.fill(
                  child: Row(
                    children: [
                      // Back button when search is active
                      Opacity(
                        opacity: _searchOpacityAnimation.value,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: controller.closeSearch,
                          tooltip: l10n.close,
                        ),
                      ),

                      // Expanding search field
                      Expanded(
                        child: Opacity(
                          opacity: _searchOpacityAnimation.value,
                          // Rebuilds as the query is typed, so the clear
                          // button shows once there is something to clear.
                          child: SelectedBuilder<TextEditingValue, bool>(
                            valueListenable: _searchController,
                            selector: (value) => value.text.isNotEmpty,
                            builder: (context, hasQuery, _) => TextField(
                              controller: _searchController,
                              focusNode: _searchFocusNode,
                              onChanged: controller.changeQuery,
                              // Fills the bar and centres in it, with or
                              // without the clear button: that button is
                              // taller than a line, and without this the
                              // text jumped to the top once it showed,
                              // away from where the hint sat.
                              expands: true,
                              maxLines: null,
                              keyboardType: TextInputType.text,
                              textInputAction: TextInputAction.search,
                              textAlignVertical: TextAlignVertical.center,
                              decoration: InputDecoration(
                                hintText: l10n.overviewInputSearchHint,
                                border: InputBorder.none,
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                suffixIcon: hasQuery
                                    ? IconButton(
                                        icon: const Icon(Icons.clear),
                                        tooltip:
                                            MaterialLocalizations.of(context)
                                                .clearButtonTooltip,
                                        onPressed: () {
                                          _searchController.clear();
                                          controller.changeQuery('');
                                        },
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _SearchToggleButton extends StatelessWidget {
  const _SearchToggleButton({
    required this.onTap,
  });
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.search),
      onPressed: onTap,
      tooltip: context.l10n.search,
      style: IconButton.styleFrom(
        backgroundColor: ColorScheme.of(context).surfaceContainerLow,
        foregroundColor: ColorScheme.of(context).onSurface,
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon),
      onPressed: onTap,
      tooltip: label,
      style: IconButton.styleFrom(
        backgroundColor: ColorScheme.of(context).surfaceContainerLow,
        foregroundColor: ColorScheme.of(context).onSurface,
      ),
    );
  }
}
