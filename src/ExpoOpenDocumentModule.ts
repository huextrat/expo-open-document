import { NativeModule, requireNativeModule } from 'expo';

declare class ExpoOpenDocumentModule extends NativeModule {
  presentPreview(uri: string, mimeType?: string): Promise<boolean>;
}

// This call loads the native module object from the JSI.
export default requireNativeModule<ExpoOpenDocumentModule>('ExpoOpenDocument');
