#import "InfoManager.h"

@implementation InfoManager

+ (instancetype)sharedInstance {
    static InfoManager *shared = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shared = [[self alloc] init];
    });
    return shared;
}

- (NSString *)getAppName {
    return [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleName"];
}

- (NSString *)getAppVersion {
    return [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"];
}

- (NSString *)getBuildNumber {
    return [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleVersion"];
}

- (NSString *)getBundleIdentifier {
    return [[NSBundle mainBundle] bundleIdentifier];
}

- (NSDictionary *)getAppInfo {
    return @{
        @"appName": [self getAppName],
        @"version": [self getAppVersion],
        @"buildNumber": [self getBuildNumber],
        @"bundleIdentifier": [self getBundleIdentifier]
    };
}

@end