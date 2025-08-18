import { NativeModule, requireNativeModule } from 'expo';

import { ExpoOpenDocumentModuleEvents } from './ExpoOpenDocument.types';

declare class ExpoOpenDocumentModule extends NativeModule<ExpoOpenDocumentModuleEvents> {
  PI: number;
  hello(): string;
  setValueAsync(value: string): Promise<void>;
}

// This call loads the native module object from the JSI.
export default requireNativeModule<ExpoOpenDocumentModule>('ExpoOpenDocument');
