#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <substrate.h>
static BOOL IPEnabled(void) { return [[NSUserDefaults standardUserDefaults] boolForKey:@"Enabled"]; }
static void IPLog(NSString *line) {
 if (!IPEnabled()) return;
 NSString *path=@"/var/mobile/Library/Logs/IslandProbe.log";
 NSString *entry=[line stringByAppendingString:@"\n"];
 NSFileHandle *h=[NSFileHandle fileHandleForWritingAtPath:path];
 if (!h) { [entry writeToFile:path atomically:YES encoding:NSUTF8StringEncoding error:nil]; return; }
 [h seekToEndOfFile]; [h writeData:[entry dataUsingEncoding:NSUTF8StringEncoding]]; [h closeFile];
}
static void IPWalk(UIView *v, NSUInteger depth, NSMutableString *out) {
 if (depth>8 || out.length>12000) return;
 CGRect f=v.frame;
 [out appendFormat:@"%@%@ frame=(%.0f,%.0f %.0fx%.0f) hidden=%d alpha=%.2f\n", [@"                " substringToIndex:MIN(depth*2,16)], NSStringFromClass(v.class),f.origin.x,f.origin.y,f.size.width,f.size.height,v.hidden,v.alpha];
 for (UIView *c in v.subviews) IPWalk(c,depth+1,out);
}
static void (*origLayout)(UIView *,SEL);
static void hookLayout(UIView *self,SEL cmd) {
 origLayout(self,cmd);
 if (!IPEnabled() || ![NSStringFromClass(self.class) containsString:@"Aperture"]) return;
 static CFTimeInterval last=0; CFTimeInterval now=CACurrentMediaTime(); if(now-last<0.5)return; last=now;
 NSMutableString *tree=[NSMutableString stringWithFormat:@"--- %@ t=%.3f ---\n",NSStringFromClass(self.class),now]; IPWalk(self,0,tree); IPLog(tree);
}
%ctor {
 Class c=NSClassFromString(@"SBUISystemApertureView");
 if(c) MSHookMessageEx(c,@selector(layoutSubviews),(IMP)hookLayout,(IMP *)&origLayout);
 IPLog([NSString stringWithFormat:@"IslandProbe loaded; candidateClass=%@",c?NSStringFromClass(c):@"missing"]);
}
