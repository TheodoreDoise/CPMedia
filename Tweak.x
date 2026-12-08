// Autoplay for the Videos tab of Club Penguin (com.disney.CPCompanion).
// UIWebView blocks playback without a tap unless mediaPlaybackRequiresUserAction is NO.

// Without this, CGRect is unknown and UIWebView is only a forward-declared class
// (no properties), which is what broke the build.
#import <UIKit/UIKit.h>

%hook UIWebView
- (id)initWithFrame:(CGRect)frame {
    UIWebView *view = %orig;
    view.mediaPlaybackRequiresUserAction = NO;
    view.allowsInlineMediaPlayback = YES;
    return view;
}
%end
