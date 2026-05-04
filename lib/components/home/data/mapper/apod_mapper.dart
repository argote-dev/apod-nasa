import 'package:apod_app/components/home/data/model/apod_response.dart';
import 'package:apod_app/components/home/domain/model/apod.dart';

final class ApodMapper {

  static Apod toDomain(ApodResponse response) {
    return Apod(
      copyright: response.copyright ?? '',
      date: response.date ?? '',
      explanation: response.explanation ?? '',
      // Use hdurl if available, otherwise fallback to url
      imageUrl: response.hdurl ?? response.url ?? '',
      mediaType: response.mediaType ?? '',
      title: response.title ?? '',
      thumbailUrl: response.url ?? '',
    );
  }
}
