import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/support/faqs/apis/faq_api_repo.dart';
import 'package:sufalamtech_s_application_2/src/support/faqs/model/faq_model.dart';
import '../../../../core/services/debouncer.dart';

class FaqProvider extends ChangeNotifier {
  final FaqApiRepo _repo = FaqApiRepo();
  final searchCtrl = TextEditingController();
  final _debouncer = Debouncer();
  int? expandedIndex;

  List<FaqRespDataModel> faqList = [];
  bool isLoading = true;
  bool isLoadingMore = false;
  bool hasMore = true;

  int currentPage = 1;
  final int pageSize = 10;

  Future<void> initialize() async {
    isLoading = true;
    faqList.clear();
    currentPage = 1;
    hasMore = true;
    searchCtrl.clear();
    expandedIndex = null;
    notifyListeners();

    await _loadFaqs(reset: true);

    isLoading = false;
    notifyListeners();
  }

  Future<void> refreshData() async {
    isLoading = true;
    expandedIndex = null;
    notifyListeners();
    await _loadFaqs(reset: true);
    isLoading = false;
    notifyListeners();
  }

  Future<void> _loadFaqs({bool reset = false}) async {
    if (reset) {
      currentPage = 1;
      faqList.clear();
      hasMore = true;
    }

    try {
      final newFaqs = await _repo.getAllFaqs(
        page: currentPage,
        itemsPerPage: pageSize,
        searchQuery: searchCtrl.text.trim().isNotEmpty ? searchCtrl.text.trim() : null,
      );

      if (reset) {
        faqList = newFaqs;
      } else {
        faqList.addAll(newFaqs);
      }

      hasMore = newFaqs.length == pageSize;
      if (hasMore) currentPage++;
    } catch (e) {
      hasMore = false;
    }

    isLoading = false;
    isLoadingMore = false;
    notifyListeners();
  }

  void onSearchChanged(String query) {
    _debouncer.run(() {
      _loadFaqs(reset: true);
    });
  }

  void loadMoreFaqs() {
    if (isLoadingMore || !hasMore) return;
    isLoadingMore = true;
    notifyListeners();
    _loadFaqs(reset: false);
  }


  void toggleFaq(int index) {
    if (expandedIndex == index) {
      expandedIndex = null;
    } else {
      expandedIndex = index;
    }
    notifyListeners();
  }

  bool isExpanded(int index) => expandedIndex == index;

  @override
  void dispose() {
    searchCtrl.dispose();
    _debouncer.cancel();
    super.dispose();
  }
}


