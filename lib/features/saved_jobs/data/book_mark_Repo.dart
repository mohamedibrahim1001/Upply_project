import 'package:upply_app/core/network/api_service.dart';

class BookmarkRepo {
  final ApiService apiService = ApiService();

  //Add bookmark
  Future<void> addBookmark(int jobId) async {
    await apiService.post(
      '/user/me/bookmarks/$jobId',
      {},
    );
  }

  //Remove bookmark
  Future<void> removeBookmark(int jobId) async {
    await apiService.delete(
      '/user/me/bookmarks/$jobId',
    );
  }

  //Get all bookmarks
  Future<List> getBookmarks() async {
  final response = await apiService.get('/user/me/bookmarks');

  print("API RESPONSE: $response"); 

  return response;
}
}