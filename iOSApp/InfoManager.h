#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface InfoManager : NSObject

+ (instancetype)sharedInstance;

- (NSString *)getAppName;
- (NSString *)getAppVersion;
- (NSString *)getBuildNumber;
- (NSString *)getBundleIdentifier;
- (NSDictionary *)getAppInfo;

@end

NS_ASSUME_NONNULL_END