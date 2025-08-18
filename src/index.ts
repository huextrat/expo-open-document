// Reexport the native module. On web, it will be resolved to ExpoOpenDocumentModule.web.ts
// and on native platforms to ExpoOpenDocumentModule.ts
export { default } from './ExpoOpenDocumentModule';
export { default as ExpoOpenDocumentView } from './ExpoOpenDocumentView';
export * from  './ExpoOpenDocument.types';
