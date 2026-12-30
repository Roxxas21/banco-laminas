import { BleClient } from '@capacitor-community/bluetooth-le';

const uuid = n => `7b3a000${n}-8f4d-4f2a-9c11-6a7e5d000001`;

window.tksConectar = async aoDesconectar => {
  await BleClient.initialize({ androidNeverForLocation: true });
  const aparelho = await BleClient.requestDevice({ services: [uuid(1)] });
  await BleClient.disconnect(aparelho.deviceId).catch(() => {});
  await BleClient.connect(aparelho.deviceId, aoDesconectar);
  const ler = async n => {
    const v = await BleClient.read(aparelho.deviceId, uuid(1), uuid(n));
    return JSON.parse(new TextDecoder().decode(v));
  };
  return { info: await ler(2), st: await ler(3), diag: await ler(4) };
};
