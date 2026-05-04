import 'package:apod_app/components/home/data/mapper/apod_mapper.dart';
import 'package:apod_app/components/home/data/model/apod_response.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApodMapper', () {
    test('should map ApodResponse to Apod correctly when all fields are present', () {
      final response = ApodResponse(
        copyright: 'NASA',
        date: '2023-10-27',
        explanation: 'Cool space photo',
        hdurl: 'https://example.com/hd.jpg',
        mediaType: 'image',
        title: 'Starry Night',
        url: 'https://example.com/sd.jpg',
      );

      final result = ApodMapper.toDomain(response);

      expect(result.copyright, 'NASA');
      expect(result.date, '27 Octubre del 2023');
      expect(result.explanation, 'Cool space photo');
      expect(result.imageUrl, 'https://example.com/hd.jpg');
      expect(result.mediaType, 'image');
      expect(result.title, 'Starry Night');
      expect(result.thumbailUrl, 'https://example.com/sd.jpg');
    });

    test('should fallback to url when hdurl is null', () {
      final response = ApodResponse(
        url: 'https://example.com/sd.jpg',
        hdurl: null,
      );

      final result = ApodMapper.toDomain(response);

      expect(result.imageUrl, 'https://example.com/sd.jpg');
    });

    test('should return empty strings for null fields', () {
      final response = ApodResponse();

      final result = ApodMapper.toDomain(response);

      expect(result.copyright, '');
      expect(result.date, '');
      expect(result.explanation, '');
      expect(result.imageUrl, '');
      expect(result.mediaType, '');
      expect(result.title, '');
      expect(result.thumbailUrl, '');
    });
  });
}
