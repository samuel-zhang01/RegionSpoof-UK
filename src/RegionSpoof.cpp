// UK adaptation: set B/A only, preserve country of origin and check writes.
// RegionSpoof.kext — overrides IOPlatformExpertDevice region props for MobileGestalt.
#include <IOKit/IOService.h>
#include <IOKit/IOLib.h>
#include <libkern/c++/OSData.h>
class com_local_RegionSpoof : public IOService {
    OSDeclareDefaultStructors(com_local_RegionSpoof)
public:
    virtual bool start(IOService *provider) override;
    virtual void stop(IOService *provider) override;
};
OSDefineMetaClassAndStructors(com_local_RegionSpoof, IOService)
bool com_local_RegionSpoof::start(IOService *provider){
    if (!IOService::start(provider)) return false;
    unsigned char region[32] = {'B','/','A'};
    OSData *rd = OSData::withBytes(region, sizeof(region));
    if (!rd) return false;
    bool ok = provider->setProperty("region-info", rd);
    rd->release();
    if (!ok) return false;
    registerService();
    return true;
}
void com_local_RegionSpoof::stop(IOService *provider){ IOService::stop(provider); }
