class LoadedData<T> {
  const LoadedData(this.value, {this.fromCache = false});
  final T value;
  final bool fromCache;
}
