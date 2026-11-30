import 'package:zedu/core/core.dart';
import 'package:zedu/features/features.dart';

import '../../../helpers/helpers.dart';

class MockApiBaseService extends Mock implements ApiBaseService {}

void main() {
  late MockApiBaseService api;
  late LaterRepository repository;

  setUp(() {
    api = MockApiBaseService();
    repository = LaterRepository(api);
  });

  test('locates a saved DM through the DM thread route', () async {
    when(
      () => api.get<Map<String, dynamic>>(
        path: '/dms/channels/ch-1/threads',
        queryParameters: {'page': 1, 'limit': 50},
      ),
    ).thenAnswer(
      (_) async => const ApiResponseModel<Map<String, dynamic>>(
        statusCode: 200,
        data: {
          'data': [
            {
              'thread_id': 'thread-1',
              'message': 'Hello',
              'channels_id': 'ch-1',
            },
          ],
        },
      ),
    );

    final message = await repository.locate(
      const LaterMessage(
        id: 'thread-1',
        channelId: 'ch-1',
        preview: 'Hello',
        isDm: true,
      ),
      isDm: true,
    );

    expect(message?['thread_id'], 'thread-1');
    verify(
      () => api.get<Map<String, dynamic>>(
        path: '/dms/channels/ch-1/threads',
        queryParameters: {'page': 1, 'limit': 50},
      ),
    ).called(1);
  });
}
