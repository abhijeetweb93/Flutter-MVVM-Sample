import '../core/network/api_client.dart';
import '../core/utils/asset_loader.dart';
import '../features/home/models/home_item_model.dart';

class HomeRepository {
  final ApiClient _apiClient;

  HomeRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  Future<List<HomeItemModel>> getHomeItems() async {
    // Load JSON from assets
    final jsonData = await AssetLoader.loadHomeData();
    final response = HomeResponseModel.fromJson(jsonData);
    return response.data;
  }

  Future<HomeItemModel> getHomeItemById(int id) async {
    final items = await getHomeItems();
    try {
      return items.firstWhere((item) => item.id == id);
    } catch (e) {
      throw Exception('Item with id $id not found');
    }
  }

  Future<List<HomeItemModel>> getItemsByCategory(String category) async {
    final items = await getHomeItems();
    return items.where((item) => item.category.toLowerCase() == category.toLowerCase()).toList();
  }
}
