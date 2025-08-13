void main(List<String> args) {
  const user = ImmutableUser('robin', 33);
  const user3 = ImmutableUser('robin', 33);
  print(identical(user3, user));
  print(user.toString());

  var user1 = user.copyWith(name:'robin1',age:34).copyWith(name:'robin',age:33);
  print(user1.toString());
  print(identical(user, user1));
}


class ImmutableUser {
  final String name;
  final int age;

  const ImmutableUser(this.name, this.age);

  @override
  String toString() {
    return "{name:${name}, age:${age}}";
  }

  ImmutableUser copyWith({String? name, int? age}) {
    return ImmutableUser(
      name ?? this.name,
      age ?? this.age
    );
  }

}
