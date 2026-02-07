abstract interface class ITypeSerializer<T> {
  String serialize(T item);
  T? deserialize(String data);
}
