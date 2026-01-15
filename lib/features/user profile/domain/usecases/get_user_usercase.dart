import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:chat_app/features/user%20profile/domain/repository/user_repository.dart';

class GetUserUsercase {
final UserRepository userRepository;
const GetUserUsercase({required this.userRepository});


Future<UserEntity> call({required String uid})async{
  return await userRepository.getUser(uid);
}

}