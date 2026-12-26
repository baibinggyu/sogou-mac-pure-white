#import <Cocoa/Cocoa.h>
int main(){@autoreleasepool{
for(int s=1;s<=2;s++){
int n=24*s;
NSBitmapImageRep *r=[[NSBitmapImageRep alloc] initWithBitmapDataPlanes:NULL pixelsWide:n pixelsHigh:n bitsPerSample:8 samplesPerPixel:4 hasAlpha:YES isPlanar:NO colorSpaceName:NSDeviceRGBColorSpace bytesPerRow:0 bitsPerPixel:32];
[NSGraphicsContext setCurrentContext:[NSGraphicsContext graphicsContextWithBitmapImageRep:r]];
[[NSColor colorWithWhite:0.83 alpha:1] setFill];[[NSBezierPath bezierPathWithRoundedRect:NSMakeRect(0,0,n,n) xRadius:4*s yRadius:4*s] fill];
[[NSColor whiteColor] setFill];[[NSBezierPath bezierPathWithRoundedRect:NSMakeRect(1,1,n-2,n-2) xRadius:4*s-1 yRadius:4*s-1] fill];
[[r representationUsingType:NSBitmapImageFileTypePNG properties:@{}] writeToFile:s==1?@"white.png":@"white@2x.png" atomically:YES];
}}}
