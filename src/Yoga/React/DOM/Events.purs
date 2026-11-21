module Yoga.React.DOM.Events
  ( RawEvent
  , MouseEvent
  , KeyboardEvent
  , FormEvent
  , FocusEvent
  , clientX
  , clientY
  , button
  , key
  , code
  , shiftKey
  , metaKey
  , targetValue
  , targetChecked
  , class Handles
  , wrapHandler
  , class EventCategory
  ) where

import Prelude

import Effect (Effect)
import Unsafe.Coerce (unsafeCoerce)

-- | The raw React synthetic event, before its category is known.
foreign import data RawEvent :: Type

-- | Per-category event types. An accessor below typechecks on exactly one of
-- | them, so it can never be applied to the wrong event — soundness by
-- | construction, with no `Maybe` anywhere.
foreign import data MouseEvent :: Type
foreign import data KeyboardEvent :: Type
foreign import data FormEvent :: Type
foreign import data FocusEvent :: Type

foreign import clientX :: MouseEvent -> Number
foreign import clientY :: MouseEvent -> Number
foreign import button :: MouseEvent -> Int
foreign import key :: KeyboardEvent -> String
foreign import code :: KeyboardEvent -> String
foreign import shiftKey :: KeyboardEvent -> Boolean
foreign import metaKey :: KeyboardEvent -> Boolean
foreign import targetValue :: FormEvent -> String
foreign import targetChecked :: FormEvent -> Boolean

-- | A value of type `h` is a valid handler for an event of category `e`.
-- | The instances decide what handler shapes are allowed for a given category
-- | and how each is turned into the raw `RawEvent -> Effect Unit` React wants.
class Handles :: Type -> Type -> Constraint
class Handles e h where
  wrapHandler :: h -> (RawEvent -> Effect Unit)

-- ignore the event (bare `Effect Unit`) — valid for every category
instance Handles e (Effect Unit) where
  wrapHandler eff = \_ -> eff
-- bare `String` handler, forms only — the value is extracted for you
else instance Handles FormEvent (String -> Effect Unit) where
  wrapHandler f = \r -> f (targetValue (unsafeCoerce r))
-- typed handler — the argument is forced to be exactly the category `e`, so
-- the accessors you may call are exactly the sound ones
else instance Handles e (e -> Effect Unit) where
  wrapHandler f = \r -> f (unsafeCoerce r)

-- | Maps a handler prop name (`onClick`, `onKeyDown`, …) to its event category.
-- | This is the single source of truth for which event a handler receives.
class EventCategory :: Symbol -> Type -> Constraint
class EventCategory (name :: Symbol) (event :: Type) | name -> event

instance EventCategory "onClick" MouseEvent
instance EventCategory "onAuxClick" MouseEvent
instance EventCategory "onDoubleClick" MouseEvent
instance EventCategory "onMouseDown" MouseEvent
instance EventCategory "onMouseUp" MouseEvent
instance EventCategory "onMouseMove" MouseEvent
instance EventCategory "onMouseEnter" MouseEvent
instance EventCategory "onMouseLeave" MouseEvent
instance EventCategory "onMouseOver" MouseEvent
instance EventCategory "onMouseOut" MouseEvent
instance EventCategory "onContextMenu" MouseEvent
instance EventCategory "onKeyDown" KeyboardEvent
instance EventCategory "onKeyUp" KeyboardEvent
instance EventCategory "onKeyPress" KeyboardEvent
instance EventCategory "onChange" FormEvent
instance EventCategory "onInput" FormEvent
instance EventCategory "onBeforeInput" FormEvent
instance EventCategory "onSubmit" FormEvent
instance EventCategory "onFocus" FocusEvent
instance EventCategory "onBlur" FocusEvent
