.intel_syntax noprefix
.data
.globl p_HidD_FlushQueue
p_HidD_FlushQueue: .quad 0
.globl p_HidD_FreePreparsedData
p_HidD_FreePreparsedData: .quad 0
.globl p_HidD_GetAttributes
p_HidD_GetAttributes: .quad 0
.globl p_HidD_GetConfiguration
p_HidD_GetConfiguration: .quad 0
.globl p_HidD_GetFeature
p_HidD_GetFeature: .quad 0
.globl p_HidD_GetHidGuid
p_HidD_GetHidGuid: .quad 0
.globl p_HidD_GetIndexedString
p_HidD_GetIndexedString: .quad 0
.globl p_HidD_GetInputReport
p_HidD_GetInputReport: .quad 0
.globl p_HidD_GetManufacturerString
p_HidD_GetManufacturerString: .quad 0
.globl p_HidD_GetMsGenreDescriptor
p_HidD_GetMsGenreDescriptor: .quad 0
.globl p_HidD_GetNumInputBuffers
p_HidD_GetNumInputBuffers: .quad 0
.globl p_HidD_GetPhysicalDescriptor
p_HidD_GetPhysicalDescriptor: .quad 0
.globl p_HidD_GetPreparsedData
p_HidD_GetPreparsedData: .quad 0
.globl p_HidD_GetProductString
p_HidD_GetProductString: .quad 0
.globl p_HidD_GetSerialNumberString
p_HidD_GetSerialNumberString: .quad 0
.globl p_HidD_Hello
p_HidD_Hello: .quad 0
.globl p_HidD_SetConfiguration
p_HidD_SetConfiguration: .quad 0
.globl p_HidD_SetFeature
p_HidD_SetFeature: .quad 0
.globl p_HidD_SetNumInputBuffers
p_HidD_SetNumInputBuffers: .quad 0
.globl p_HidD_SetOutputReport
p_HidD_SetOutputReport: .quad 0
.globl p_HidP_GetButtonArray
p_HidP_GetButtonArray: .quad 0
.globl p_HidP_GetButtonCaps
p_HidP_GetButtonCaps: .quad 0
.globl p_HidP_GetCaps
p_HidP_GetCaps: .quad 0
.globl p_HidP_GetData
p_HidP_GetData: .quad 0
.globl p_HidP_GetExtendedAttributes
p_HidP_GetExtendedAttributes: .quad 0
.globl p_HidP_GetLinkCollectionNodes
p_HidP_GetLinkCollectionNodes: .quad 0
.globl p_HidP_GetScaledUsageValue
p_HidP_GetScaledUsageValue: .quad 0
.globl p_HidP_GetSpecificButtonCaps
p_HidP_GetSpecificButtonCaps: .quad 0
.globl p_HidP_GetSpecificValueCaps
p_HidP_GetSpecificValueCaps: .quad 0
.globl p_HidP_GetUsageValue
p_HidP_GetUsageValue: .quad 0
.globl p_HidP_GetUsageValueArray
p_HidP_GetUsageValueArray: .quad 0
.globl p_HidP_GetUsages
p_HidP_GetUsages: .quad 0
.globl p_HidP_GetUsagesEx
p_HidP_GetUsagesEx: .quad 0
.globl p_HidP_GetValueCaps
p_HidP_GetValueCaps: .quad 0
.globl p_HidP_GetVersionInternal
p_HidP_GetVersionInternal: .quad 0
.globl p_HidP_InitializeReportForID
p_HidP_InitializeReportForID: .quad 0
.globl p_HidP_MaxDataListLength
p_HidP_MaxDataListLength: .quad 0
.globl p_HidP_MaxUsageListLength
p_HidP_MaxUsageListLength: .quad 0
.globl p_HidP_SetButtonArray
p_HidP_SetButtonArray: .quad 0
.globl p_HidP_SetData
p_HidP_SetData: .quad 0
.globl p_HidP_SetScaledUsageValue
p_HidP_SetScaledUsageValue: .quad 0
.globl p_HidP_SetUsageValue
p_HidP_SetUsageValue: .quad 0
.globl p_HidP_SetUsageValueArray
p_HidP_SetUsageValueArray: .quad 0
.globl p_HidP_SetUsages
p_HidP_SetUsages: .quad 0
.globl p_HidP_TranslateUsagesToI8042ScanCodes
p_HidP_TranslateUsagesToI8042ScanCodes: .quad 0
.globl p_HidP_UnsetUsages
p_HidP_UnsetUsages: .quad 0
.globl p_HidP_UsageListDifference
p_HidP_UsageListDifference: .quad 0
.text
.globl stub_HidD_FlushQueue
stub_HidD_FlushQueue:
    jmp QWORD PTR [rip+p_HidD_FlushQueue]
.globl stub_HidD_FreePreparsedData
stub_HidD_FreePreparsedData:
    jmp QWORD PTR [rip+p_HidD_FreePreparsedData]
.globl stub_HidD_GetAttributes
stub_HidD_GetAttributes:
    jmp QWORD PTR [rip+p_HidD_GetAttributes]
.globl stub_HidD_GetConfiguration
stub_HidD_GetConfiguration:
    jmp QWORD PTR [rip+p_HidD_GetConfiguration]
.globl stub_HidD_GetFeature
stub_HidD_GetFeature:
    jmp QWORD PTR [rip+p_HidD_GetFeature]
.globl stub_HidD_GetHidGuid
stub_HidD_GetHidGuid:
    jmp QWORD PTR [rip+p_HidD_GetHidGuid]
.globl stub_HidD_GetIndexedString
stub_HidD_GetIndexedString:
    jmp QWORD PTR [rip+p_HidD_GetIndexedString]
.globl stub_HidD_GetInputReport
stub_HidD_GetInputReport:
    jmp QWORD PTR [rip+p_HidD_GetInputReport]
.globl stub_HidD_GetManufacturerString
stub_HidD_GetManufacturerString:
    jmp QWORD PTR [rip+p_HidD_GetManufacturerString]
.globl stub_HidD_GetMsGenreDescriptor
stub_HidD_GetMsGenreDescriptor:
    jmp QWORD PTR [rip+p_HidD_GetMsGenreDescriptor]
.globl stub_HidD_GetNumInputBuffers
stub_HidD_GetNumInputBuffers:
    jmp QWORD PTR [rip+p_HidD_GetNumInputBuffers]
.globl stub_HidD_GetPhysicalDescriptor
stub_HidD_GetPhysicalDescriptor:
    jmp QWORD PTR [rip+p_HidD_GetPhysicalDescriptor]
.globl stub_HidD_GetPreparsedData
stub_HidD_GetPreparsedData:
    jmp QWORD PTR [rip+p_HidD_GetPreparsedData]
.globl stub_HidD_GetProductString
stub_HidD_GetProductString:
    jmp QWORD PTR [rip+p_HidD_GetProductString]
.globl stub_HidD_GetSerialNumberString
stub_HidD_GetSerialNumberString:
    jmp QWORD PTR [rip+p_HidD_GetSerialNumberString]
.globl stub_HidD_Hello
stub_HidD_Hello:
    jmp QWORD PTR [rip+p_HidD_Hello]
.globl stub_HidD_SetConfiguration
stub_HidD_SetConfiguration:
    jmp QWORD PTR [rip+p_HidD_SetConfiguration]
.globl stub_HidD_SetFeature
stub_HidD_SetFeature:
    jmp QWORD PTR [rip+p_HidD_SetFeature]
.globl stub_HidD_SetNumInputBuffers
stub_HidD_SetNumInputBuffers:
    jmp QWORD PTR [rip+p_HidD_SetNumInputBuffers]
.globl stub_HidD_SetOutputReport
stub_HidD_SetOutputReport:
    jmp QWORD PTR [rip+p_HidD_SetOutputReport]
.globl stub_HidP_GetButtonArray
stub_HidP_GetButtonArray:
    jmp QWORD PTR [rip+p_HidP_GetButtonArray]
.globl stub_HidP_GetButtonCaps
stub_HidP_GetButtonCaps:
    jmp QWORD PTR [rip+p_HidP_GetButtonCaps]
.globl stub_HidP_GetCaps
stub_HidP_GetCaps:
    jmp QWORD PTR [rip+p_HidP_GetCaps]
.globl stub_HidP_GetData
stub_HidP_GetData:
    jmp QWORD PTR [rip+p_HidP_GetData]
.globl stub_HidP_GetExtendedAttributes
stub_HidP_GetExtendedAttributes:
    jmp QWORD PTR [rip+p_HidP_GetExtendedAttributes]
.globl stub_HidP_GetLinkCollectionNodes
stub_HidP_GetLinkCollectionNodes:
    jmp QWORD PTR [rip+p_HidP_GetLinkCollectionNodes]
.globl stub_HidP_GetScaledUsageValue
stub_HidP_GetScaledUsageValue:
    jmp QWORD PTR [rip+p_HidP_GetScaledUsageValue]
.globl stub_HidP_GetSpecificButtonCaps
stub_HidP_GetSpecificButtonCaps:
    jmp QWORD PTR [rip+p_HidP_GetSpecificButtonCaps]
.globl stub_HidP_GetSpecificValueCaps
stub_HidP_GetSpecificValueCaps:
    jmp QWORD PTR [rip+p_HidP_GetSpecificValueCaps]
.globl stub_HidP_GetUsageValue
stub_HidP_GetUsageValue:
    jmp QWORD PTR [rip+p_HidP_GetUsageValue]
.globl stub_HidP_GetUsageValueArray
stub_HidP_GetUsageValueArray:
    jmp QWORD PTR [rip+p_HidP_GetUsageValueArray]
.globl stub_HidP_GetUsages
stub_HidP_GetUsages:
    jmp QWORD PTR [rip+p_HidP_GetUsages]
.globl stub_HidP_GetUsagesEx
stub_HidP_GetUsagesEx:
    jmp QWORD PTR [rip+p_HidP_GetUsagesEx]
.globl stub_HidP_GetValueCaps
stub_HidP_GetValueCaps:
    jmp QWORD PTR [rip+p_HidP_GetValueCaps]
.globl stub_HidP_GetVersionInternal
stub_HidP_GetVersionInternal:
    jmp QWORD PTR [rip+p_HidP_GetVersionInternal]
.globl stub_HidP_InitializeReportForID
stub_HidP_InitializeReportForID:
    jmp QWORD PTR [rip+p_HidP_InitializeReportForID]
.globl stub_HidP_MaxDataListLength
stub_HidP_MaxDataListLength:
    jmp QWORD PTR [rip+p_HidP_MaxDataListLength]
.globl stub_HidP_MaxUsageListLength
stub_HidP_MaxUsageListLength:
    jmp QWORD PTR [rip+p_HidP_MaxUsageListLength]
.globl stub_HidP_SetButtonArray
stub_HidP_SetButtonArray:
    jmp QWORD PTR [rip+p_HidP_SetButtonArray]
.globl stub_HidP_SetData
stub_HidP_SetData:
    jmp QWORD PTR [rip+p_HidP_SetData]
.globl stub_HidP_SetScaledUsageValue
stub_HidP_SetScaledUsageValue:
    jmp QWORD PTR [rip+p_HidP_SetScaledUsageValue]
.globl stub_HidP_SetUsageValue
stub_HidP_SetUsageValue:
    jmp QWORD PTR [rip+p_HidP_SetUsageValue]
.globl stub_HidP_SetUsageValueArray
stub_HidP_SetUsageValueArray:
    jmp QWORD PTR [rip+p_HidP_SetUsageValueArray]
.globl stub_HidP_SetUsages
stub_HidP_SetUsages:
    jmp QWORD PTR [rip+p_HidP_SetUsages]
.globl stub_HidP_TranslateUsagesToI8042ScanCodes
stub_HidP_TranslateUsagesToI8042ScanCodes:
    jmp QWORD PTR [rip+p_HidP_TranslateUsagesToI8042ScanCodes]
.globl stub_HidP_UnsetUsages
stub_HidP_UnsetUsages:
    jmp QWORD PTR [rip+p_HidP_UnsetUsages]
.globl stub_HidP_UsageListDifference
stub_HidP_UsageListDifference:
    jmp QWORD PTR [rip+p_HidP_UsageListDifference]
