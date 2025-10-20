import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:poputchik/features/websocket_android/presentation/cubit/websocket/websocket_cubit.dart';

@RoutePage()
class WebsocketTestPage extends StatefulWidget {
  const WebsocketTestPage({super.key});

  @override
  State<WebsocketTestPage> createState() => _WebsocketTestPageState();
}

class _WebsocketTestPageState extends State<WebsocketTestPage>
    with TickerProviderStateMixin {
  late TabController _tabController;

  final _urlController = TextEditingController(
    text: 'wss://d5dg66gi2oq7t90ue37d.ql6wied2.apigw.yandexcloud.net/websocket',
  );
  final _tokenController = TextEditingController(
    text: 'TEST_WEBSOCKET_USER_TOKEN',
  );
  final _messageController = TextEditingController(
    text: '{"target_uid": "USER_UID_ПОЛУЧАТЕЛЯ", "message": "Текст сообщения"}',
  );
  final _userUidController =
      TextEditingController(); // Контроллер для отображения user_uid
  final List<String> _messages = []; // Список для хранения логов сообщений

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _urlController.dispose();
    _tokenController.dispose();
    _messageController.dispose();
    _userUidController.dispose(); // Очищаем контроллер
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              GetIt.I<WebsocketCubit>(), // Используем экземпляр из GetIt
      child: Scaffold(
        appBar: AppBar(
          title: const Text('WebSocket Тестер'),
          bottom: TabBar(
            controller: _tabController,
            tabs: const <Widget>[
              Tab(text: 'Настройки'),
              Tab(text: 'Логи сообщений'),
            ],
          ),
        ),
        body: BlocConsumer<WebsocketCubit, WebsocketState>(
          listener: (context, state) {
            if (state is WebsocketError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            } else if (state is WebsocketConnected) {
              final userUid = state.websocket.connectionUid;
              _userUidController.text = userUid;
              _messageController.text =
                  '{"target_uid": "$userUid", "message": "Текст сообщения"}';
              _messages.add('Подключено. Ваш UID: $userUid');
              setState(() {});
            } else if (state is MessageReceived) {
              final message = state.message;
              if (message.containsKey('message') &&
                  !message.containsKey('sender') &&
                  !message.containsKey('uid')) {
                // Это ответ от сервера (например, подтверждение операции)
                _messages.add('Сервер: ${message['message']}');
              } else if ((message.containsKey('sender') ||
                      message.containsKey('uid')) &&
                  message.containsKey('message')) {
                // Это JSON-сообщение с полями sender или uid и message
                final sender =
                    message['sender'] ??
                    message['uid'] ??
                    'Неизвестный отправитель';
                final text = message['message'] ?? 'Пустое сообщение';
                _messages.add('$sender: $text');
              } else if (message.containsKey('text')) {
                // Это просто текстовое сообщение
                _messages.add('Получено: ${message['text']}');
              } else {
                _messages.add('Получено сообщение неизвестного формата');
              }
              setState(() {});
            } else if (state is WebsocketDisconnected) {
              _userUidController.clear();
              _messages.add('Отключено.');
              setState(() {});
            }
          },
          builder: (context, state) {
            return TabBarView(
              controller: _tabController,
              children: [
                // Вкладка 1: Настройки
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Поля ввода URL и токена
                      TextField(
                        controller: _urlController,
                        decoration: const InputDecoration(
                          labelText: 'WebSocket URL',
                        ),
                      ),
                      TextField(
                        controller: _tokenController,
                        decoration: const InputDecoration(
                          labelText: 'Токен авторизации',
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Кнопки подключения/отключения
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed:
                                state is! WebsocketConnecting &&
                                        state is! WebsocketConnected &&
                                        state is! MessageReceived
                                    ? () => context
                                        .read<WebsocketCubit>()
                                        .connect(_tokenController.text)
                                    : null,
                            child: const Text('Подключиться'),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed:
                                state is WebsocketConnected ||
                                        state is MessageReceived
                                    ? () => context
                                        .read<WebsocketCubit>()
                                        .disconnect(_tokenController.text)
                                    : null,
                            child: const Text('Отключиться'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Статус подключения
                      Text(
                        _getStatusText(state),
                        style: TextStyle(
                          color: _getStatusColor(state),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Отображение user_uid
                      TextField(
                        controller: _userUidController,
                        readOnly: true,
                        decoration: const InputDecoration(
                          labelText: 'Ваш User UID',
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                // Вкладка 2: Логи сообщений
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Поле ввода сообщения
                      TextField(
                        controller: _messageController,
                        decoration: const InputDecoration(
                          labelText: 'Сообщение',
                        ),
                      ),
                      ElevatedButton(
                        onPressed:
                            state is WebsocketConnected ||
                                    state is MessageReceived
                                ? () => context.read<WebsocketCubit>().send(
                                  _messageController.text,
                                )
                                : null,
                        child: const Text('Отправить'),
                      ),
                      const SizedBox(height: 20),

                      // Логи сообщений
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ListView.builder(
                            itemCount: _messages.length,
                            itemBuilder: (context, index) {
                              return Text(_messages[index]);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String _getStatusText(WebsocketState state) {
    if (state is WebsocketConnecting) return 'Статус: Подключение...';
    if (state is WebsocketConnected || state is MessageReceived)
      return 'Статус: Подключено';
    if (state is WebsocketDisconnecting) return 'Статус: Отключение...';
    return 'Статус: Отключено';
  }

  Color _getStatusColor(WebsocketState state) {
    if (state is WebsocketConnected || state is MessageReceived)
      return Colors.green;
    if (state is WebsocketError) return Colors.red;
    return Colors.orange;
  }
}
