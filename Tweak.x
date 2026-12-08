// Autoplay for the Videos tab of Club Penguin (com.disney.CPCompanion).
// UIWebView blocks playback without a tap unless mediaPlaybackRequiresUserAction is NO.
%hook UIWebView
- (id)initWithFrame:(CGRect)frame {
    UIWebView *view = %orig;
    view.mediaPlaybackRequiresUserAction = NO;
    view.allowsInlineMediaPlayback = YES;
    return view;
}
%end
