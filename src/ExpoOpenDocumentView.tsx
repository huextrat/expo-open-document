import { requireNativeView } from 'expo';
import * as React from 'react';

import { ExpoOpenDocumentViewProps } from './ExpoOpenDocument.types';

const NativeView: React.ComponentType<ExpoOpenDocumentViewProps> =
  requireNativeView('ExpoOpenDocument');

export default function ExpoOpenDocumentView(props: ExpoOpenDocumentViewProps) {
  return <NativeView {...props} />;
}
