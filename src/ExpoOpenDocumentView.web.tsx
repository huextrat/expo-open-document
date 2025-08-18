import * as React from 'react';

import { ExpoOpenDocumentViewProps } from './ExpoOpenDocument.types';

export default function ExpoOpenDocumentView(props: ExpoOpenDocumentViewProps) {
  return (
    <div>
      <iframe
        style={{ flex: 1 }}
        src={props.url}
        onLoad={() => props.onLoad({ nativeEvent: { url: props.url } })}
      />
    </div>
  );
}
