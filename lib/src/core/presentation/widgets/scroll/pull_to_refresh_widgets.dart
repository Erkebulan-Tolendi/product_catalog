import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:product_catalog/src/core/constant/localization/translations/app_localizations.g.dart';

class RefreshClassicHeader extends StatelessWidget {
  const RefreshClassicHeader({super.key});

  @override
  Widget build(BuildContext context) => ClassicHeader(
    completeText: AppLocalizations.of(context)!.refreshComplete,
    releaseText: AppLocalizations.of(context)!.refreshRelease,
    idleText: AppLocalizations.of(context)!.refreshIdle,
    failedText: AppLocalizations.of(context)!.refreshFailed,
    refreshingText: AppLocalizations.of(context)!.refreshing,
    // completeText: '',
    // completeIcon: null,
    // completeDuration: Duration.zero,
  );
}

class RefreshClassicFooter extends StatelessWidget {
  const RefreshClassicFooter({super.key});

  @override
  Widget build(BuildContext context) => ClassicFooter(
    idleText: '',
    failedText: AppLocalizations.of(context)!.refreshFailed,
    loadingText: AppLocalizations.of(context)!.loading,
    canLoadingText: AppLocalizations.of(context)!.canLoading,
    noDataText: '',
    idleIcon: null,
  );
}
