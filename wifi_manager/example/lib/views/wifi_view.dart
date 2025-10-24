import 'package:clover/clover.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:wifi_manager_example/view_models.dart';

class WifiView extends StatelessWidget {
  Logger get logger => Logger('WifiView');

  const WifiView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = ViewModel.of<WifiViewModel>(context);
    final enabled = viewModel.enabled;
    final configuredNetworks = viewModel.configuredNetworks;
    final connectionInfo = viewModel.connectionInfo;
    final dhcpInfo = viewModel.dhcpInfo;
    for (var network in configuredNetworks) {
      logger.info(network);
    }
    logger.info(connectionInfo);
    logger.info(dhcpInfo);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(title: Text('WiFi'), pinned: true),
          SliverToBoxAdapter(
            child: SwitchListTile(
              title: const Text('WiFi'),
              value: enabled,
              onChanged: (value) => viewModel.enable(value),
            ),
          ),
          SliverList.separated(
            itemBuilder: (context, index) {
              final config = configuredNetworks[index];
              return ListTile(
                title: Text(config.ssid),
                onTap: () => viewModel.enableNetwork(config.networkId),
              );
            },
            separatorBuilder: (context, index) {
              return const Divider();
            },
            itemCount: configuredNetworks.length,
          ),
        ],
      ),
    );
  }
}
