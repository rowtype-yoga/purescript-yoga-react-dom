-- | Handlers that read their event, for the props that type their handler as a bare
-- | `Effect Unit`: `createElement` hands a handler that takes an argument the React event.
-- |
-- | ```purescript
-- | canvas { onClick: onClick \event -> log (show event.clientX) }
-- | ```
module Yoga.React.DOM.Handler where

import Prelude
import Effect (Effect)
import Yoga.React.DOM.Event (FocusEvent, MouseEvent)
import Unsafe.Coerce (unsafeCoerce)

onClick :: (MouseEvent -> Effect Unit) -> Effect Unit
onClick = unsafeCoerce

onFocus :: (FocusEvent -> Effect Unit) -> Effect Unit
onFocus = unsafeCoerce

onBlur :: (FocusEvent -> Effect Unit) -> Effect Unit
onBlur = unsafeCoerce

onMouseEnter :: (MouseEvent -> Effect Unit) -> Effect Unit
onMouseEnter = unsafeCoerce

onMouseLeave :: (MouseEvent -> Effect Unit) -> Effect Unit
onMouseLeave = unsafeCoerce

onMouseOver :: (MouseEvent -> Effect Unit) -> Effect Unit
onMouseOver = unsafeCoerce

onMouseOut :: (MouseEvent -> Effect Unit) -> Effect Unit
onMouseOut = unsafeCoerce

onMouseDown :: (MouseEvent -> Effect Unit) -> Effect Unit
onMouseDown = unsafeCoerce

onMouseMove :: (MouseEvent -> Effect Unit) -> Effect Unit
onMouseMove = unsafeCoerce
