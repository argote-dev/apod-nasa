import 'package:apod_app/components/home/data/model/apod_response.dart';
import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

final class ApodMapper {

  static Apod toDomain(ApodResponse response) {
    return Apod(
      copyright: response.copyright ?? '',
      date: _formatDate(response.date),
      explanation: response.explanation ?? '',
      // Use hdurl if available, otherwise fallback to url
      imageUrl: response.hdurl ?? response.url ?? '',
      mediaType: response.mediaType ?? '',
      title: response.title ?? '',
      thumbailUrl: response.url ?? '',
    );
  }

  static String _formatDate(String? date) {
    if (date == null || date.isEmpty) return '';
    try {
      final dateTime = DateTime.parse(date);
      initializeDateFormatting('es');
      
      final formatter = DateFormat("dd MMMM 'del' yyyy", 'es');
      String formatted = formatter.format(dateTime);
      
      if (formatted.isNotEmpty) {
        final parts = formatted.split(' ');
        if (parts.length >= 2) {
          parts[1] = parts[1][0].toUpperCase() + parts[1].substring(1);
          formatted = parts.join(' ');
        }
      }
      
      return formatted;
    } catch (e) {
      return date;
    }
  }
}
