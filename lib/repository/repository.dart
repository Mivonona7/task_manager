class Repository<T> {
  final List<T> _items = [];

  void add(T item) => _items.add(item);
  void remove(T item) => _items.remove(item);
  List<T> get all => List.unmodifiable(_items);
}
