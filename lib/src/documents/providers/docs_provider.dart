import 'package:flutter/material.dart';
import '../apis/doc_apis.dart';
import '../models/doc_items_model.dart';
import '../models/doc_args_model.dart';

class DocsProvider extends ChangeNotifier {
  final DocumentsApiRepo _documentsApiRepo = DocumentsApiRepo();

  TravelDocumentsModel travelDocumentsModel = TravelDocumentsModel();
  int selectedTab = 0;

  final List<DocumentsItemModel> docs = [];
  List<DocumentsItemModel> filteredDocs = [];

  bool isLoading = false;
  bool isLoadingMore = false;
  int currentPage = 1;
  final int pageSize = 10;
  bool hasMoreData = true;

  /// Initialize provider
  Future<void> initialize() async {
    resetState();
    travelDocumentsModel = TravelDocumentsModel(tabs: ['All', 'Hotel', 'Transport', 'Sightseeing'],);
    await fetchDocs(isInitialLoad: true);
  }

  /// Fetch documents from API
  Future<void> fetchDocs({bool isInitialLoad = true}) async {
    if (isInitialLoad) {
      isLoading = true;
      currentPage = 1;
      hasMoreData = true;
      docs.clear();
      notifyListeners();
    } else {
      if (isLoadingMore || !hasMoreData) return;
      isLoadingMore = true;
      notifyListeners();
    }

    try {
      final newDocs = await _documentsApiRepo.getDocs(
        page: currentPage,
        itemsPerPage: pageSize,
      );

      if (newDocs.isNotEmpty) {
        docs.addAll(newDocs);
        currentPage++;
        hasMoreData = newDocs.length == pageSize;
      } else {
        hasMoreData = false;
      }

      _filterDocs();
    } catch (e) {
      debugPrint("Error fetching documents: $e");
      hasMoreData = false;
    }

    isLoading = false;
    isLoadingMore = false;
    notifyListeners();
  }

  /// Switch Tab Logic
  void switchTab(int index) {
    if (index != selectedTab) {
      selectedTab = index;
      refreshDocs();
    }
  }

  /// Filter Documents based on selected Tab
  void _filterDocs() {
    if (selectedTab == 0) {
      filteredDocs = List.from(docs);
    } else {
      final selectedCategory = travelDocumentsModel.tabs?[selectedTab] ?? '';
      filteredDocs = docs.where((doc) => doc.event?.toLowerCase() == selectedCategory.toLowerCase()).toList();
    }
  }

  /// Pull-to-refresh
  Future<void> refreshDocs() async {
    currentPage = 1;
    hasMoreData = true;
    docs.clear();
    filteredDocs.clear();
    await fetchDocs(isInitialLoad: true);
  }

  /// Reset provider state
  void resetState() {
    travelDocumentsModel = TravelDocumentsModel();
    selectedTab = 0;
    docs.clear();
    filteredDocs.clear();
    isLoading = false;
    isLoadingMore = false;
    currentPage = 1;
    hasMoreData = true;
  }

}