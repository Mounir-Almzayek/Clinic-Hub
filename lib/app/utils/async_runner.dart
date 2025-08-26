import 'package:async/async.dart';
import 'package:dio/dio.dart';

enum MultipleCallsBehavior {
  abortNew,
  abortOld,
}

class AsyncRunner<T> {
  CancelableOperation<T>? _currentOperation;
  CancelToken? dioCancelToken;

  final MultipleCallsBehavior multipleCallsBehavior;
  final int maxRetryAttempts;
  final Duration retryDelay;
  final bool useExponentialBackoff;
  final Duration? timeout;

  AsyncRunner({
    this.multipleCallsBehavior = MultipleCallsBehavior.abortNew,
    this.maxRetryAttempts = 4,
    this.retryDelay = const Duration(milliseconds: 500),
    this.useExponentialBackoff = true,
    this.timeout,
  });

  /// Getter for the current running operation.
  CancelableOperation<T>? get currentOperation => _currentOperation;

  /// Runs the asynchronous task with the provided callbacks.
  ///
  /// The [task] must accept a [CancelToken] parameter which will be used by Dio.
  Future<CancelableOperation<T>?> run({
    /// The asynchronous task to perform.
    /// It must receive a [CancelToken] to support cancellation.
    required Future<T> Function(CancelToken cancelToken) task,

    /// Callback executed at the start of the operation.
    void Function()? onStart,

    /// Callback executed on success with the resulting value.
    void Function(T result)? onSuccess,

    /// Callback executed when an error occurs, with the error passed.
    void Function(Object error)? onError,

    /// Callback executed when the operation is cancelled.
    void Function()? onCancel,
  }) async {
    // If there's an ongoing operation, handle it according to the specified behavior.
    if (_currentOperation != null && !_currentOperation!.isCompleted) {
      if (multipleCallsBehavior == MultipleCallsBehavior.abortNew) {
        // For abortNew behavior, ignore the new call.
        return null;
      } else {
        // For abortOld behavior, cancel the ongoing operation.
        cancel();
      }
    }

    // Create a new Dio CancelToken for the network request.
    dioCancelToken = CancelToken();

    // Execute the onStart callback.
    onStart?.call();

    int attempt = 0;
    Duration currentRetryDelay = retryDelay;
    CancelableOperation<T>? newOperation;

    // Retry loop: keep trying until success or maximum attempts are reached.
    while (true) {
      try {
        // Execute the task and pass the cancel token.
        Future<T> taskFuture = task(dioCancelToken!);
        if (timeout != null) {
          taskFuture = taskFuture.timeout(timeout!);
        }
        newOperation = CancelableOperation<T>.fromFuture(
          taskFuture,
          onCancel: () {
            onCancel?.call();
          },
        );

        // Wait for the result of the task.
        T result = await newOperation.value;
        onSuccess?.call(result);
        _currentOperation = newOperation;
        return newOperation;
      } catch (e) {
        attempt++;
        if (attempt > maxRetryAttempts) {
          onError?.call(e);
          _currentOperation = newOperation;
          return newOperation;
        } else {
          await Future.delayed(currentRetryDelay);
          if (useExponentialBackoff) {
            currentRetryDelay *= 2;
          }
        }
      }
    }
  }

  /// Cancels the current operation if any.
  void cancel({
    /// Callback executed when the operation is cancelled.
    void Function()? onCancel,
  }) {
    onCancel?.call();
    _currentOperation?.cancel();
    dioCancelToken?.cancel("Cancelled by AsyncRunner");
    _currentOperation = null;
  }
}
