declare module '@trezor/network-bitcoin-types' { export type BitcoinNetworkSymbol = 'btc'|'test'|'regtest'|'ltc'|'doge'|'zec'|'bch'; export type BitcoinLikeAddress = string & { __b: 1 }; }
declare module '@trezor/type-utils' { export type KeysOfUnion<T> = T extends T ? keyof T : never; export type NarrowObjectWithKey<T, K> = any; }
