import { registerWebModule, NativeModule } from 'expo';

import { ExpoOpenDocumentModuleEvents } from './ExpoOpenDocument.types';

class ExpoOpenDocumentModule extends NativeModule<ExpoOpenDocumentModuleEvents> {
  PI = Math.PI;
  async setValueAsync(value: string): Promise<void> {
    this.emit('onChange', { value });
  }
  hello() {
    return 'Hello world! 👋';
  }
}

export default registerWebModule(ExpoOpenDocumentModule, 'ExpoOpenDocumentModule');
