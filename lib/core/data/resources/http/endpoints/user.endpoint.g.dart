// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.endpoint.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter

class _UserEndpoint implements UserEndpoint {
  _UserEndpoint(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<dynamic> patchImage(
    String? id,
    String? ifMatch,
    Uint8List dto,
    String? envId,
    String? companyId,
  ) async {
    final _extra = <String, dynamic>{'authenticate': true};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Content-Type':
          'application/json;odata.metadata=minimal;odata.streaming=true;IEEE754Compatible=false',
      r'If-Match': ifMatch,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = dto;
    final _options = _setStreamType<dynamic>(
      Options(
            method: 'PATCH',
            headers: _headers,
            extra: _extra,
            contentType:
                'application/json;odata.metadata=minimal;odata.streaming=true;IEEE754Compatible=false',
          )
          .compose(
            _dio.options,
            'v2.0/${envId}/Production/api/ML/app1/v2.0/companies%28${companyId}%29/salesML%28${id}%29/DeliveryPic',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch(_options);
    final _value = _result.data;
    return _value;
  }

  @override
  Future<dynamic> patchSignature(
    String? id,
    String? ifMatch,
    Uint8List dto,
    String? envId,
    String? companyId,
  ) async {
    final _extra = <String, dynamic>{'authenticate': true};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Content-Type':
          'application/json;odata.metadata=minimal;odata.streaming=true;IEEE754Compatible=false',
      r'If-Match': ifMatch,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = dto;
    final _options = _setStreamType<dynamic>(
      Options(
            method: 'PATCH',
            headers: _headers,
            extra: _extra,
            contentType:
                'application/json;odata.metadata=minimal;odata.streaming=true;IEEE754Compatible=false',
          )
          .compose(
            _dio.options,
            'v2.0/${envId}/Production/api/ML/app1/v2.0/companies%28${companyId}%29/salesML%28${id}%29/Signature',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch(_options);
    final _value = _result.data;
    return _value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
