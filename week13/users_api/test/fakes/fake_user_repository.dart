import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/features/users/user.dart';
import 'package:users_api/features/users/user_repository.dart';

class FakeUserRepository implements UserRepository {
  final bool fail;
  final Duration delay;

  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  final List<User> _users = <User>[
    const User(
      id: 1,
      name: 'Leanne Graham',
      username: 'Bret',
      email: 'sincere@april.biz',
      phone: '1-770-736-8031 x56442',
      website: 'hildegard.org',
      address: Address(
        street: 'Kulas Light',
        suite: 'Apt. 556',
        city: 'Gwenborough',
        zipcode: '92998-3874',
        geo: Geo(lat: -37.3159, lng: 81.1496),
      ),
      company: (name: 'Romaguera-Crona', catchPhrase: 'Multi-layered client-server neural-net'),
    ),
    const User(
      id: 2,
      name: 'Ervin Howell',
      username: 'Antonette',
      email: 'shanna@melissa.tv',
      phone: '010-692-6593 x09125',
      website: null,
      address: Address(
        street: 'Victor Plains',
        suite: 'Suite 879',
        city: 'Wisokyburgh',
        zipcode: '90566-7771',
        geo: Geo(lat: -43.9509, lng: -34.4618),
      ),
      company: (name: 'Deckow-Crist', catchPhrase: 'Proactive didactic contingency'),
    ),
  ];

  Future<void> _gate() async {
    await Future<void>.delayed(delay);

    if (fail) {
      throw const NoConnectionException();
    }
  }

  @override
  Future<UsersResult> getAll() async {
    await _gate();

    return (items: _users, fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    await _gate();

    for (final User usr in _users) {
      if (usr.id == id) {
        return usr;
      }
    }

    throw const NotFoundException();
  }

  @override
  Future<User> create(User draft) async {
    await _gate();

    final User created = User(
      id: _users.length + 1,
      name: draft.name,
      username: draft.username,
      email: draft.email,
      phone: draft.phone,
      website: draft.website,
      address: draft.address,
      company: draft.company,
    );

    _users.add(created);
    return created;
  }
}