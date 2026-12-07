import 'package:mxc_sdk_dart/mxc_sdk_dart.dart';
import 'package:mxc_sdk_dart/src/errors.dart' show nativeStatusError;
import 'package:test/test.dart';

void main() {
  test('a native error keeps its structured details', () {
    final error = nativeStatusError(
      11,
      message: 'path is not absolute',
      detailsJson: '{"path": "relative\\\\dir"}',
    );
    expect(error.code, MxcErrorCode.policyValidation);
    expect(error.ffiStatus, 11);
    expect(error.details, {'path': r'relative\dir'});
    expect(error.toString(), isNot(contains('relative')));
  });

  test('a native error without details has none', () {
    expect(nativeStatusError(12).details, isNull);
  });

  for (final json in ['not json', '[1]', '"text"']) {
    test('malformed details are a backend error: $json', () {
      expect(
        () => nativeStatusError(11, detailsJson: json),
        throwsA(
          isA<MxcError>()
              .having((e) => e.code, 'code', MxcErrorCode.backendError)
              .having((e) => e.ffiStatus, 'ffiStatus', 11),
        ),
      );
    });
  }
}
