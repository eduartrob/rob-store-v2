// lib/app/app_module.dart

import 'package:http/http.dart' as http;
import '../features/data/datasource/service_get.dart';
import '../features/data/datasource/weather_service_impl.dart';
import '../features/data/repository/weather_repository_impl.dart';
import '../features/domain/useCase/get_weather.dart';
import '../features/domain/repository/weather_repository.dart';
import '../features/presentation/providers/weather_provider.dart';
import '../core/network/base_api_client.dart';

class AppModule {
  static final AppModule _instance = AppModule._internal();

  factory AppModule() {
    return _instance;
  }
  
  AppModule._internal();

  late WeatherNotifier weatherNotifier;
  late GetCurrentWeather getWeatherUseCase;
  late WeatherRepository weatherRepository;
  late WeatherService weatherService;
  late BaseApiClient apiClient;
  late http.Client httpClient;

  void init() {

    httpClient = http.Client();
    apiClient = BaseApiClient();
    weatherService = WeatherServiceImpl(apiClient: apiClient);
    weatherRepository = WeatherRepositoryImpl(weatherService: weatherService);
    getWeatherUseCase = GetCurrentWeather(repository: weatherRepository);
    weatherNotifier = WeatherNotifier(getWeatherUseCase: getWeatherUseCase);
  }
}