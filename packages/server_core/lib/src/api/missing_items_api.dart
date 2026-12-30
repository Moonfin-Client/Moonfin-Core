abstract interface class MissingItemsApi {
  Future<Set<String>> missingItems(List<String> ids);
}
