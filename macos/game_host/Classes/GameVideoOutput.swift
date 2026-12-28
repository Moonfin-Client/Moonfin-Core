import CoreVideo
#if canImport(FlutterMacOS)
import FlutterMacOS
#else
import Flutter
#endif
import Foundation
import libretro_host

// Serves the host's converted frames to Flutter as an external texture. The host
// already writes BGRA, so this copies straight into a 32BGRA CVPixelBuffer.
final class GameVideoOutput: NSObject, FlutterTexture {
  private let textures: FlutterTextureRegistry
  private let host: OpaquePointer
  private(set) var textureId: Int64 = -1

  private let frames = GameFramePool()
  private var alive = true
  private let lock = NSLock()

  init(textures: FlutterTextureRegistry, host: OpaquePointer) {
    self.textures = textures
    self.host = host
    super.init()
    textureId = textures.register(self)
  }

  func copyPixelBuffer() -> Unmanaged<CVPixelBuffer>? {
    lock.lock()
    defer { lock.unlock() }
    guard alive else { return nil }

    var data: UnsafeRawPointer?
    var width: Int32 = 0
    var height: Int32 = 0
    var stride: Int32 = 0
    guard lh_get_frame(host, &data, &width, &height, &stride) == 1,
      let src = data, width > 0, height > 0
    else { return nil }

    let w = Int(width)
    let h = Int(height)
    guard let pb = frames.nextBuffer(width: w, height: h) else { return nil }

    CVPixelBufferLockBaseAddress(pb, [])
    if let dst = CVPixelBufferGetBaseAddress(pb) {
      let dstStride = CVPixelBufferGetBytesPerRow(pb)
      let srcStride = Int(stride)
      let rowBytes = min(dstStride, srcStride)
      for row in 0..<h {
        memcpy(
          dst.advanced(by: row * dstStride), src.advanced(by: row * srcStride),
          rowBytes)
      }
    }
    CVPixelBufferUnlockBaseAddress(pb, [])
    return Unmanaged.passRetained(pb)
  }

  // Called from the host run loop when a new frame is ready.
  func frameAvailable() {
    let id = textureId
    lock.lock()
    let isAlive = alive
    lock.unlock()
    guard isAlive else { return }
    DispatchQueue.main.async { [weak self] in
      self?.textures.textureFrameAvailable(id)
    }
  }

  func teardown() {
    lock.lock()
    alive = false
    lock.unlock()
    textures.unregisterTexture(textureId)
  }
}

// Pixel buffers for the frames handed to Flutter. The macOS engine lets go of a
// buffer as soon as it has made a Metal texture from it, before the GPU has
// drawn it. With nothing else holding on, the buffer goes straight back to the
// pool and its surface draws black, so the latest few are held here until the
// frames using them are done.
final class GameFramePool {
  // As many frames as Flutter can have on their way to the screen.
  static let heldFrames = 3

  private var pool: CVPixelBufferPool?
  private var width = 0
  private var height = 0
  private var held: [CVPixelBuffer] = []

  func nextBuffer(width: Int, height: Int) -> CVPixelBuffer? {
    if pool == nil || self.width != width || self.height != height {
      pool = Self.makePool(width: width, height: height)
      self.width = width
      self.height = height
    }
    guard let pool else { return nil }

    var buffer: CVPixelBuffer?
    guard CVPixelBufferPoolCreatePixelBuffer(nil, pool, &buffer) == kCVReturnSuccess,
      let buffer
    else { return nil }

    held.append(buffer)
    if held.count > Self.heldFrames { held.removeFirst() }
    return buffer
  }

  private static func makePool(width: Int, height: Int) -> CVPixelBufferPool? {
    let attrs: [String: Any] = [
      kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
      kCVPixelBufferWidthKey as String: width,
      kCVPixelBufferHeightKey as String: height,
      kCVPixelBufferIOSurfacePropertiesKey as String: [:] as [String: Any],
      kCVPixelBufferMetalCompatibilityKey as String: true,
    ]
    var pool: CVPixelBufferPool?
    CVPixelBufferPoolCreate(nil, nil, attrs as CFDictionary, &pool)
    return pool
  }
}
