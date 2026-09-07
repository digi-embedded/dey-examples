// Copyright (C) 2026, Digi International Inc.
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const ConnectCoreDemo());

abstract final class DigiColors {
  static const green = Color(0xff84c361);
  static const darkGreen = Color(0xff41823c);
  static const darkGray = Color(0xff4b4f53);
  static const lightGreen = Color(0xffeff7eb);
}

class ConnectCoreDemo extends StatelessWidget {
  const ConnectCoreDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digi Product Showcase',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: DigiColors.green,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xfff5f6f4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: DigiColors.darkGray,
          surfaceTintColor: Colors.white,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        useMaterial3: true,
      ),
      home: const ProductGridPage(),
    );
  }
}

class DigiProduct {
  const DigiProduct({
    required this.name,
    required this.family,
    required this.description,
    required this.features,
    required this.imageAsset,
    required this.purchaseUrl,
    required this.color,
  });

  final String name;
  final String family;
  final String description;
  final List<String> features;
  final String imageAsset;
  final String purchaseUrl;
  final Color color;
}

const connectCorePurchaseUrl =
    'https://www.digi.com/products/embedded-systems/digi-connectcore';

const products = <DigiProduct>[
  DigiProduct(
    name: 'Digi ConnectCore 95',
    family: 'System-on-Module',
    description:
        'High-performance wireless all-in-one SOM solution based on NXP i.MX 95 with integrated cloud, security, AI/ML services and scalability for industrial IoT applications.',
    features: ['All-in-one platform in a system-on-module',
               'Complete industrial i.MX 95 embedded SOM platform',
               'AI/ML NXP® eIQ® Neutron neural processing unit (NPU)',
               'Pre-certified tri-band 802.11ax Wi-Fi 6E and Bluetooth® 5',
               'Digi SMTplus form factor (40 x 45 mm) for ultimate reliability',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-95.png',
    purchaseUrl: connectCorePurchaseUrl,
    color: DigiColors.darkGreen,
  ),
  DigiProduct(
    name: 'Digi ConnectCore MP2',
    family: 'System-on-Module',
    description:
        'Versatile, secure, wireless system-on-module with NPU and ISP for edge AI and computer-vision applications and complete Linux support in Digi SMTplus form factor.',
    features: ['Industrial-grade, scalable, embedded SOM platform',
               'NPU and ISP providing edge AI and computer vision capabilities',
               'Pre-certified tri-band Wi-Fi 6E 802.11ax and Bluetooth 5.4',
               'Digi SMTplus form factor (30 x 30 mm) for ultimate reliability',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-mp2.png',
    purchaseUrl: 'https://www.digi.com/products/embedded-systems/digi-connectcore/system-on-modules/digi-connectcore-mp2',
    color: DigiColors.darkGreen,
  ),
  DigiProduct(
    name: 'Digi ConnectCore MP1',
    family: 'System-on-Module',
    description:
        'Intelligent, wireless and secure embedded system-on-module based on the STM32MP1 MPU family, with turnkey Linux support in the robust Digi SMTplus standard form factor.',
    features: ['Industrial-grade, scalable, embedded SOM platform',
               'STMicroelectronics STM32MP13 and STM32MP15',
               'Pre-certified dual-band Wi-Fi 5 (802.11ac) and Bluetooth 5.2',
               'Digi SMTplus form factor (29 x 29 mm) for ultimate reliability',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-mp1.png',
    purchaseUrl: 'https://www.digi.com/products/embedded-systems/digi-connectcore/system-on-modules/digi-connectcore-mp1',
    color: DigiColors.darkGreen,
  ),
  DigiProduct(
    name: 'Digi ConnectCore 91/93',
    family: 'System-on-Module',
    description:
        'Embedded, wireless system-on-module based on the NXP i.MX 91/93 processor, with AI/ML NPU, designed for longevity and scalability in industrial IoT applications.',
    features: ['Industrial i.MX 91/93 single/dual-core embedded SOM platform',
               'AI/ML Arm Ethos U65 micro neural processing unit (NPU)',
               'Pre-certified dual-band 802.11ax Wi-Fi 6 and Bluetooth 5.4',
               'Digi SMTplus form factor (40 mm x 45 mm) for ultimate reliability',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-91-93.png',
    purchaseUrl: 'https://www.digi.com/products/embedded-systems/digi-connectcore/system-on-modules/digi-connectcore-9',
    color: DigiColors.green,
  ),
  DigiProduct(
    name: 'Digi ConnectCore 8M Mini',
    family: 'System-on-Module',
    description:
        'Embedded system-on-module based on the NXP i.MX 8M Mini processor with built-in Video Processing Unit (VPU); designed for longevity and scalability in industrial IoT applications.',
    features: ['Industrial i.MX 8M Mini quad-core system-on-module',
               'Digi SMTplus form factor (40 mm x 45 mm) for ultimate reliability and design freedom',
               'Display and camera capabilities with graphics and video hardware acceleration',
               'Pre-certified dual-band 802.11a/b/g/n/ac and Bluetooth 5 connectivity',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-8m-mini.png',
    purchaseUrl: 'https://www.digi.com/products/embedded-systems/digi-connectcore/system-on-modules/digi-connectcore-8m-mini',
    color: DigiColors.darkGreen,
  ),
  DigiProduct(
    name: 'Digi ConnectCore 8M Nano',
    family: 'System-on-Module',
    description:
        'Embedded system-on-module based on the NXP i.MX 8M Nano processor; designed for longevity and scalability in industrial IoT applications.',
    features: ['Industrial i.MX 8M Nano single/quad-core system-on-module',
               'Digi SMTplus form factor (40 mm x 45 mm) for ultimate reliability and design freedom',
               'Display and camera capabilities with graphics and video hardware acceleration',
               'Pre-certified dual-band 802.11a/b/g/n/ac and Bluetooth 5 connectivity',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-8m-nano.png',
    purchaseUrl: 'https://www.digi.com/products/embedded-systems/digi-connectcore/system-on-modules/i-mx-8m-nano-som',
    color: DigiColors.darkGreen,
  ),
  DigiProduct(
    name: 'Digi ConnectCore 8X',
    family: 'System-on-Module',
    description:
        'Intelligent and connected embedded system-on-module based on the NXP i.MX 8X, with scalable dual/quad-core performance for industrial IoT applications.',
    features: ['Industrial i.MX 8X quad/dual-core SOM and SBC platform family',
               'Digi SMTplus form factor (40 mm x 45 mm) for ultimate reliability and design freedom',
               'Multi-display and camera capabilities with hardware acceleration',
               'Pre-certified dual-band 802.11a/b/g/n/ac 2x2 and Bluetooth 5 connectivity',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-8x.png',
    purchaseUrl: 'https://www.digi.com/products/embedded-systems/digi-connectcore/system-on-modules/i-mx-8x-som',
    color: DigiColors.darkGreen,
  ),
  DigiProduct(
    name: 'Digi ConnectCore 6UL',
    family: 'System-on-Module',
    description:
        'Intelligent and connected embedded system-on-module based on the NXP i.MX6 UL, with turnkey Linux software support in a stamp-sized form factor.',
    features: ['Stamp-sized, secure, connected System-on-Module platform',
               'NXP i.MX6UL, Cortex-A7 at 528 MHz',
               'Digi SMTplus form factor',
               'Pre-certified 802.11a/b/g/n/ac and Bluetooth 5 connectivity',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-6ul.png',
    purchaseUrl: 'https://www.digi.com/products/embedded-systems/digi-connectcore/system-on-modules/connectcore-for-i-mx6ul',
    color: DigiColors.green,
  ),
  DigiProduct(
    name: 'Digi ConnectCore 6+',
    family: 'System-on-Module',
    description:
        'NXP i.MX6Plus based surface-mount module solution with scalable, quad-core performance and integrated wireless.',
    features: ['Scalable Cortex-A9 multi-core performance',
               'Cost-effective, reliable, low-profile surface-mount module form factor',
               'Pre-certified 802.11a/b/g/n/ac and Bluetooth 5',
               'Digi Embedded Yocto Linux and Digi TrustFence security support'],
    imageAsset: 'assets/images/connectcore-6plus.png',
    purchaseUrl: 'https://www.digi.com/products/embedded-systems/digi-connectcore/system-on-modules/connectcore-6',
    color: DigiColors.darkGreen,
  ),
];

class ProductGridPage extends StatelessWidget {
  const ProductGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        titleSpacing: 18,
        title: Row(
          children: [
            Image.asset(
              'assets/images/digi-logo.png',
              width: 110,
              height: 36,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 14),
            Container(width: 1, height: 28, color: const Color(0xffd9ddd7)),
            const SizedBox(width: 14),
            const Expanded(
              child: Text(
                'Connect with Confidence',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: DigiColors.darkGray,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(4),
          child: ColoredBox(
            color: DigiColors.green,
            child: SizedBox(width: double.infinity, height: 4),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: DigiColors.green,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: const Text(
              'Digi ConnectCore Embedded Solutions',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: DigiColors.darkGray,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 900
                    ? 4
                    : constraints.maxWidth >= 560
                    ? 2
                    : 1;

                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: columns == 1 ? 1.65 : 1.12,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) =>
                      ProductCard(product: products[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({required this.product, super.key});

  final DigiProduct product;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ProductDetailsPage(product: product),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: ProductIllustration(product: product)),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: DigiColors.lightGreen,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      child: Text(
                        product.family.toUpperCase(),
                        style: const TextStyle(
                          color: DigiColors.darkGreen,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductIllustration extends StatelessWidget {
  const ProductIllustration({required this.product, super.key});

  final DigiProduct product;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: const [Colors.white, Colors.white],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Image.asset(
          product.imageAsset,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({required this.product, super.key});

  final DigiProduct product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(28),
            children: [
              SizedBox(
                height: 260,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: ProductIllustration(product: product),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                product.family.toUpperCase(),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: DigiColors.green,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product.name,
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(
                product.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              Text(
                'Highlights',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (final feature in product.features)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.check_circle, color: product.color),
                  title: Text(feature),
                ),
              const SizedBox(height: 24),
              PurchaseSection(product: product),
            ],
          ),
        ),
      ),
    );
  }
}

class PurchaseSection extends StatelessWidget {
  const PurchaseSection({required this.product, super.key});

  final DigiProduct product;

  Future<void> _copyPurchaseLink(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: product.purchaseUrl));
    if (!context.mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Purchase link copied to clipboard')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: DigiColors.lightGreen,
        border: Border.all(color: DigiColors.green),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.shopping_cart_outlined, color: DigiColors.darkGreen),
              SizedBox(width: 12),
              Text(
                'Purchase',
                style: TextStyle(
                  color: DigiColors.darkGray,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Visit the official Digi website for purchasing information about ${product.name}.',
          ),
          const SizedBox(height: 16),
          SelectableText(
            product.purchaseUrl,
            style: const TextStyle(
              color: DigiColors.darkGreen,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
              decorationColor: DigiColors.darkGreen,
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () => _copyPurchaseLink(context),
            style: FilledButton.styleFrom(
              backgroundColor: DigiColors.darkGreen,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.content_copy_outlined),
            label: const Text('Copy purchase link'),
          ),
        ],
      ),
    );
  }
}
