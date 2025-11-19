import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/theme/resources.dart';
import 'package:product_catalog/src/core/utils/extensions/string_extension.dart';

@RoutePage()
class DetailImagePage extends StatefulWidget {
  final List<String>? images;
  final int initialIndex;

  const DetailImagePage({super.key, this.images, this.initialIndex = 0});

  @override
  State<DetailImagePage> createState() => _DetailImagePageState();
}

class _DetailImagePageState extends State<DetailImagePage> {
  late int _currentIndex;
  late CarouselSliderController _carouselController;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _carouselController = CarouselSliderController();
  }

  List<String> get _imageList => widget.images ?? [];

  void _goToPage(int index) {
    setState(() {
      _currentIndex = index;
    });
    _carouselController.animateToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
      ),
      body: Column(
        children: [
          // Main Image Carousel
          Expanded(
            child: Container(
              color: AppColors.backgroundInputGrey,
              child: Center(
                child: CarouselSlider.builder(
                  itemCount: _imageList.length,
                  carouselController: _carouselController,
                  options: CarouselOptions(
                    height: double.infinity,
                    viewportFraction: 1.0,
                    enableInfiniteScroll: _imageList.length > 1,
                    initialPage: _currentIndex,
                    onPageChanged: (index, reason) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                  ),
                  itemBuilder: (context, index, realIndex) {
                    final imageUrl = _imageList[index].handleImageStringNullable() ?? '';
                    return InteractiveViewer(
                      panEnabled: true,
                      boundaryMargin: const EdgeInsets.all(20),
                      minScale: 0.5,
                      maxScale: 4.0,
                      child: Center(
                        child: imageUrl.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: imageUrl,
                                fit: BoxFit.contain,
                                height: double.infinity,
                                width: double.infinity,
                                placeholder: (context, url) => Container(color: AppColors.grayLight1),
                                errorWidget: (context, url, error) =>
                                    const ColoredBox(color: AppColors.grayLight1, child: Icon(Icons.error)),
                              )
                            : null,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // Dots Indicator
          if (_imageList.length > 1) ...[
            const Gap(16),
            DotsIndicator(
              dotsCount: _imageList.length,
              position: _currentIndex.toDouble(),
              onTap: (pos) => _goToPage(pos.toInt()),
              decorator: const DotsDecorator(
                size: Size(8, 8),
                activeSize: Size(10, 10),
                color: Color(0xFFD9D9D9),
                activeColor: AppColors.base700,
                spacing: EdgeInsets.symmetric(horizontal: 4),
              ),
            ),
            const Gap(16),
          ],

          // Thumbnail Gallery
          if (_imageList.length > 1)
            Container(
              height: 100,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _imageList.length,
                separatorBuilder: (context, index) => const Gap(8),
                itemBuilder: (context, index) {
                  final imageUrl = _imageList[index].handleImageStringNullable() ?? '';
                  final isSelected = _currentIndex == index;

                  return GestureDetector(
                    onTap: () => _goToPage(index),
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isSelected ? AppColors.primary500 : Colors.transparent, width: 2),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child:  CachedNetworkImage(
                                imageUrl: imageUrl,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  color: AppColors.backgroundInputGrey,
                                  child: const Center(
                                    child: SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: AppColors.backgroundInputGrey,

                                ),
                              )
                          
                      ),
                    ),
                  );
                },
              ),
            ),

          const Gap(24),
        ],
      ),
    );
  }
}
