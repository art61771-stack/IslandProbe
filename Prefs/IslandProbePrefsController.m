#import <Preferences/PSListController.h>
#import <Preferences/PSSpecifier.h>
@interface IslandProbePrefsController : PSListController
@end
@implementation IslandProbePrefsController
- (NSArray *)specifiers {
 if (!_specifiers) {
  PSSpecifier *group=[PSSpecifier groupSpecifierWithName:@"诊断记录"];
  PSSpecifier *toggle=[PSSpecifier preferenceSpecifierNamed:@"启用灵动岛诊断" target:self set:@selector(setPreferenceValue:specifier:) get:@selector(readPreferenceValue:) detail:nil cell:PSSwitchCell edit:nil];
  [toggle setProperty:@"Enabled" forKey:@"key"];
  [toggle setProperty:@"com.zuotian.islandprobe" forKey:@"defaults"];
  _specifiers=@[group,toggle];
 }
 return _specifiers;
}
- (id)readPreferenceValue:(PSSpecifier *)s { return [[NSUserDefaults standardUserDefaults] objectForKey:[s propertyForKey:@"key"]] ?: @NO; }
- (void)setPreferenceValue:(id)v specifier:(PSSpecifier *)s { NSUserDefaults *d=[NSUserDefaults standardUserDefaults]; [d setObject:v forKey:[s propertyForKey:@"key"]]; [d synchronize]; }
@end
