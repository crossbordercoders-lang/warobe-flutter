// lib/data/clothing_data.dart

class ClothingItem {
  final String id;
  final String category;
  final String imageUrl;

  ClothingItem({required this.id, required this.category, required this.imageUrl});
}

// User-provided image URLs
final Map<String, List<String>> categoryImageUrls = {
  "Tops": [
    "https://rukminim2.flixcart.com/image/612/612/xif0q/shirt/n/d/j/xl-new-classy-white-shubhflax-original-imah7tuhghgrg5zr.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/shirt/5/a/g/m-men-regular-slim-fit-solid-button-down-collar-formal-shirt-original-imahycvg4uzh4myz.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/l2urv680/shirt/l/l/v/m-men-slim-fit-solid-mandarin-collar-casual-shirt-mildin-original-image3grbehs7b7a.jpeg?q=70",
  ],
  "Bottoms": [
    "https://rukminim2.flixcart.com/image/612/612/xif0q/trouser/u/v/c/34-kctr-xyz-cbrd-stlg-fubar-original-imah6zzyjwtnh6va.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/trouser/x/u/j/28-mt-sb-mancrew-original-imagh79hzsacmnep.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/trouser/p/o/s/30-formal-trouser-navy-blue-aarati-enterprise-original-imah7fftaazhrqy4.jpeg?q=70",
  ],
  "Shoes": [
    "https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/y/t/k/-original-imagzry4bykfpxap.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/u/u/p/12-nw-241-vip-officeshoe-big-12-12-aacrab-black-original-imahdhz4x4wpmx8k.jpeg?q=70",
  ],
  "Accessories": [
    "https://rukminim2.flixcart.com/image/612/612/xif0q/hand-bag-purse/g/x/l/-original-imagsy433w352gqg.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/wallet/r/b/k/nylon-wallet-with-zipper-black-wallet-original-imahf23j73vhd7f3.jpeg?q=70",
    "https://rukminim2.flixcart.com/image/612/612/xif0q/watch/c/c/r/-original-imagsg6hhy6bdf5w.jpeg?q=70",
  ],
};

// Generate the final data map from the URLs
final Map<String, List<ClothingItem>> clothingData =
categoryImageUrls.map((category, urls) {
  return MapEntry(
    category,
    urls.asMap().entries.map((entry) {
      int index = entry.key;
      String url = entry.value;
      return ClothingItem(
        id: '${category.toLowerCase()}$index',
        category: category,
        imageUrl: url,
      );
    }).toList(),
  );
});