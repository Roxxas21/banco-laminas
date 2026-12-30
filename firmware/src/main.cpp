#include <Arduino.h>
#include <NimBLEDevice.h>
#ifndef TKS_FIRMWARE_VERSION
#define TKS_FIRMWARE_VERSION "1.0.0"
#endif
#ifndef TKS_HARDWARE_REVISION
#define TKS_HARDWARE_REVISION "A"
#endif
static const char* SERVICE_UUID = "7b3a0001-8f4d-4f2a-9c11-6a7e5d000001";
static const char* INFO_UUID = "7b3a0002-8f4d-4f2a-9c11-6a7e5d000001";
static const char* STATUS_UUID = "7b3a0003-8f4d-4f2a-9c11-6a7e5d000001";
static const char* DIAG_UUID = "7b3a0004-8f4d-4f2a-9c11-6a7e5d000001";
NimBLECharacteristic* statusChar = nullptr;
bool connected = false;
unsigned long lastTick = 0;
class Callbacks : public NimBLEServerCallbacks {
  void onConnect(NimBLEServer*, NimBLEConnInfo&) override { connected = true; }
  void onDisconnect(NimBLEServer*, NimBLEConnInfo&, int) override {
    connected = false;
    NimBLEDevice::startAdvertising();
  }
};
String statusJson() {
  String s = "{\"status\":\"online\",\"ble_connected\":";
  s += connected ? "true" : "false";
  s += ",\"firmware\":\"" TKS_FIRMWARE_VERSION "\",\"hardware_revision\":\"" TKS_HARDWARE_REVISION "\"}";
  return s;
}
void setup() {
  Serial.begin(115200);
  NimBLEDevice::init("TKS-S3");
  auto* server = NimBLEDevice::createServer();
  server->setCallbacks(new Callbacks());
  auto* service = server->createService(SERVICE_UUID);
  auto* info = service->createCharacteristic(INFO_UUID, NIMBLE_PROPERTY::READ);
  info->setValue("{\"name\":\"Turf Key System\",\"model\":\"TKS-S3\",\"firmware\":\"" TKS_FIRMWARE_VERSION "\"}");
  statusChar = service->createCharacteristic(STATUS_UUID, NIMBLE_PROPERTY::READ | NIMBLE_PROPERTY::NOTIFY);
  statusChar->setValue(statusJson().c_str());
  auto* diag = service->createCharacteristic(DIAG_UUID, NIMBLE_PROPERTY::READ);
  diag->setValue("{\"self_test\":\"not_implemented\"}");
  service->start();
  auto* adv = NimBLEDevice::getAdvertising();
  adv->addServiceUUID(SERVICE_UUID);
  adv->enableScanResponse(true);
  adv->setName("TKS-S3");
  adv->start();
  Serial.println("TKS-S3 BLE advertising");
}
void loop() {
  if (millis() - lastTick > 2000) {
    lastTick = millis();
    statusChar->setValue(statusJson().c_str());
    if (connected) statusChar->notify();
  }
  delay(10);
}
