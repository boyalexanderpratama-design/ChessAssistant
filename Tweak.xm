#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

// Integration scaffold only. Add app-specific UI hooks after identifying
// the target app, supported iOS versions, and permitted integration points.
%ctor {
    NSLog(@"[ChessAssistant] scaffold loaded");
}
