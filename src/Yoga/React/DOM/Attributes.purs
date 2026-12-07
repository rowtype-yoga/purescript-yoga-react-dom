module Yoga.React.DOM.Attributes where

import Prelude

import Yoga.React.DOM.Attributes.AutoCapitalize (AutoCapitalize)
import Yoga.React.DOM.Attributes.InputMode (InputMode)
import Yoga.React.DOM.Attributes.YesOrNo (YesOrNo)
import Yoga.React.DOM.Event (FocusEvent, KeyboardEvent, MouseEvent, PointerEvent, TouchEvent)
import Data.Nullable (Nullable)
import Effect (Effect)
import Effect.Uncurried (EffectFn1, mkEffectFn1)
import ForgetMeNot (Id)
import React.Basic (Ref) as React
import Type.Row (type (+))
import Unsafe.Coerce (unsafeCoerce)
import Yoga.React.DOM.Internal (CSS)

--type BaseAttributes = BaseAttributesR ()
type BaseAttributes = BaseAttributesF Id ()

type BaseAttributesR r =
  ReactAttributes
    + BaseHTMLAttributes
    + BaseHTMLHandlers
    + ARIA_Attributes
    + r

type BaseAttributesF :: forall k. (Type -> k) -> Row k -> Row k
type BaseAttributesF f r =
  ReactAttributesF f
    + BaseHTMLAttributesF f
    + BaseHTMLHandlersF f
    + ARIA_AttributesF f
    + r

type ReactAttributes r = ReactAttributesF Id r

type ReactAttributesF :: forall k. (Type -> k) -> Row k -> Row k
type ReactAttributesF f r =
  ( key :: f String
  , dangerouslySetInnerHTML :: f { __html :: String }
  , ref :: f ReactRef
  , suppressContentEditableWarning :: f Boolean
  , suppressHydrationWarning :: f Boolean
  , style :: f CSS
  | r
  )

type BaseHTMLAttributes r = BaseHTMLAttributesF Id r

type BaseHTMLAttributesF :: forall k. (Type -> k) -> Row k -> Row k
type BaseHTMLAttributesF f r =
  ( accessKey :: f String
  , autoCapitalize :: f AutoCapitalize
  , className :: f String
  , contentEditable :: f Boolean
  , draggable :: f Boolean
  , enterKeyHint :: f String
  , hidden :: f Boolean -- there's also until-found, but come on
  , id :: f String
  , inputMode :: f InputMode
  , is :: f String -- what is this?
  , itemProp :: f String
  , itemRef :: f String
  , itemScope :: f Boolean
  , itemType :: f String
  , lang :: f String
  , role :: f String --| Specifies the element role explicitly for assistive technologies.
  , slot :: f String --| Specifies the slot name when using shadow DOM.
  , spellCheck :: f Boolean --| If explicitly set to true or false, enables or disables spellchecking.
  , tabIndex :: f Int --| Overrides the default Tab button behavior. Avoid using values other than -1 and 0.
  , title :: f String --| Specifies the tooltip text for the element.
  , translate :: f YesOrNo --| Passing 'no' excludes the element content from being translated
  | r
  )

type BaseHTMLHandlers r = BaseHTMLHandlersF Id r

newtype ReactEventHandler e = ReactEventHandler (EffectFn1 e Unit)

type BaseHTMLHandlersF :: forall k. (Type -> k) -> Row k -> Row k
type BaseHTMLHandlersF f r =
  ( onAnimationEnd :: f (Effect Unit)
  , onAnimationEndCapture :: f (Effect Unit)
  , onAnimationIteration :: f (Effect Unit)
  , onAnimationIterationCapture :: f (Effect Unit)
  , onAnimationStart :: f (Effect Unit)
  , onAnimationStartCapture :: f (Effect Unit)
  , onAuxClick :: f (MouseEvent -> Effect Unit)
  , onAuxClickCapture :: f (MouseEvent -> Effect Unit)
  , onBeforeInput :: f (Effect Unit)
  , onBeforeInputCapture :: f (Effect Unit)
  , onBlur :: f (FocusEvent -> Effect Unit)
  , onBlurCapture :: f (FocusEvent -> Effect Unit)
  , onClick :: f (MouseEvent -> Effect Unit)
  , onClickCapture :: f (MouseEvent -> Effect Unit)
  , onCompositionEnd :: f (Effect Unit)
  , onCompositionEndCapture :: f (Effect Unit)
  , onCompositionStart :: f (Effect Unit)
  , onCompositionStartCapture :: f (Effect Unit)
  , onCompositionUpdate :: f (Effect Unit)
  , onCompositionUpdateCapture :: f (Effect Unit)
  , onContextMenu :: f (MouseEvent -> Effect Unit)
  , onContextMenuCapture :: f (MouseEvent -> Effect Unit)
  , onCopy :: f (Effect Unit)
  , onCopyCapture :: f (Effect Unit)
  , onCut :: f (Effect Unit)
  , onCutCapture :: f (Effect Unit)
  , onDoubleClick :: f (MouseEvent -> Effect Unit)
  , onDoubleClickCapture :: f (MouseEvent -> Effect Unit)
  , onDrag :: f (Effect Unit)
  , onDragCapture :: f (Effect Unit)
  , onDragEnd :: f (Effect Unit)
  , onDragEndCapture :: f (Effect Unit)
  , onDragEnter :: f (Effect Unit)
  , onDragEnterCapture :: f (Effect Unit)
  , onDragStart :: f (Effect Unit)
  , onDragStartCapture :: f (Effect Unit)
  , onDrop :: f (Effect Unit)
  , onDropCapture :: f (Effect Unit)
  , onFocus :: f (FocusEvent -> Effect Unit)
  , onFocusCapture :: f (FocusEvent -> Effect Unit)
  , onGotPointerCapture :: f (PointerEvent -> Effect Unit)
  , onGotPointerCaptureCapture :: f (PointerEvent -> Effect Unit)
  , onKeyDown :: f (KeyboardEvent -> Effect Unit)
  , onKeyDownCapture :: f (KeyboardEvent -> Effect Unit)
  , onKeyUp :: f (KeyboardEvent -> Effect Unit)
  , onKeyUpCapture :: f (KeyboardEvent -> Effect Unit)
  , onMouseDown :: f (MouseEvent -> Effect Unit)
  , onMouseDownCapture :: f (MouseEvent -> Effect Unit)
  , onMouseEnter :: f (MouseEvent -> Effect Unit)
  , onMouseEnterCapture :: f (MouseEvent -> Effect Unit)
  , onMouseLeave :: f (MouseEvent -> Effect Unit)
  , onMouseLeaveCapture :: f (MouseEvent -> Effect Unit)
  , onMouseMove :: f (MouseEvent -> Effect Unit)
  , onMouseMoveCapture :: f (MouseEvent -> Effect Unit)
  , onMouseOut :: f (MouseEvent -> Effect Unit)
  , onMouseOutCapture :: f (MouseEvent -> Effect Unit)
  , onMouseUp :: f (MouseEvent -> Effect Unit)
  , onMouseUpCapture :: f (MouseEvent -> Effect Unit)
  , onPointerCancel :: f (PointerEvent -> Effect Unit)
  , onPointerCancelCapture :: f (PointerEvent -> Effect Unit)
  , onPointerDown :: f (PointerEvent -> Effect Unit)
  , onPointerDownCapture :: f (PointerEvent -> Effect Unit)
  , onPointerEnter :: f (PointerEvent -> Effect Unit)
  , onPointerEnterCapture :: f (PointerEvent -> Effect Unit)
  , onPointerLeave :: f (PointerEvent -> Effect Unit)
  , onPointerLeaveCapture :: f (PointerEvent -> Effect Unit)
  , onPointerMove :: f (PointerEvent -> Effect Unit)
  , onPointerMoveCapture :: f (PointerEvent -> Effect Unit)
  , onPointerOut :: f (PointerEvent -> Effect Unit)
  , onPointerOutCapture :: f (PointerEvent -> Effect Unit)
  , onPointerUp :: f (PointerEvent -> Effect Unit)
  , onPointerUpCapture :: f (PointerEvent -> Effect Unit)
  , onPaste :: f (Effect Unit)
  , onPasteCapture :: f (Effect Unit)
  , onScroll :: f (Effect Unit)
  , onScrollCapture :: f (Effect Unit)
  , onSelect :: f (Effect Unit)
  , onSelectCapture :: f (Effect Unit)
  , onTouchCancel :: f (Effect Unit)
  , onTouchCancelCapture :: f (Effect Unit)
  , onTouchEnd :: f (TouchEvent -> Effect Unit)
  , onTouchEndCapture :: f (TouchEvent -> Effect Unit)
  , onTouchMove :: f (Effect Unit)
  , onTouchMoveCapture :: f (Effect Unit)
  , onTouchStart :: f (Effect Unit)
  , onTouchStartCapture :: f (Effect Unit)
  , onTransitionEnd :: f (Effect Unit)
  , onTransitionEndCapture :: f (Effect Unit)
  , onWheel :: f (Effect Unit)
  , onWheelCapture :: f (Effect Unit)
  | r
  )

--type BaseHTMLHandlersF :: forall k. (Type -> k) -> Row k -> Row k
--type BaseHTMLHandlersF f r =
--  ( onAnimationEnd :: f (ReactEventHandler AnimationEvent)
--  , onAnimationEndCapture :: f (ReactEventHandler AnimationEvent)
--  , onAnimationIteration :: f (ReactEventHandler AnimationEvent)
--  , onAnimationIterationCapture :: f (ReactEventHandler AnimationEvent)
--  , onAnimationStart :: f (ReactEventHandler AnimationEvent)
--  , onAnimationStartCapture :: f (ReactEventHandler AnimationEvent)
--  , onAuxClick :: f (ReactEventHandler MouseEvent)
--  , onAuxClickCapture :: f (ReactEventHandler MouseEvent)
--  , onBeforeInput :: f (ReactEventHandler InputEvent)
--  , onBeforeInputCapture :: f (ReactEventHandler InputEvent)
--  , onBlur :: f (ReactEventHandler FocusEvent)
--  , onBlurCapture :: f (ReactEventHandler FocusEvent)
--  , onClick :: f (ReactEventHandler MouseEvent)
--  , onClickCapture :: f (ReactEventHandler MouseEvent)
--  , onCompositionEnd :: f (ReactEventHandler CompositionEvent)
--  , onCompositionEndCapture :: f (ReactEventHandler CompositionEvent)
--  , onCompositionStart :: f (ReactEventHandler CompositionEvent)
--  , onCompositionStartCapture :: f (ReactEventHandler CompositionEvent)
--  , onCompositionUpdate :: f (ReactEventHandler CompositionEvent)
--  , onCompositionUpdateCapture :: f (ReactEventHandler CompositionEvent)
--  , onContextMenu :: f (ReactEventHandler MouseEvent)
--  , onContextMenuCapture :: f (ReactEventHandler MouseEvent)
--  , onCopy :: f (ReactEventHandler ClipboardEvent)
--  , onCopyCapture :: f (ReactEventHandler ClipboardEvent)
--  , onCut :: f (ReactEventHandler ClipboardEvent)
--  , onCutCapture :: f (ReactEventHandler ClipboardEvent)
--  , onDoubleClick :: f (ReactEventHandler MouseEvent)
--  , onDoubleClickCapture :: f (ReactEventHandler MouseEvent)
--  , onDrag :: f (ReactEventHandler DragEvent)
--  , onDragCapture :: f (ReactEventHandler DragEvent)
--  , onDragEnd :: f (ReactEventHandler DragEvent)
--  , onDragEndCapture :: f (ReactEventHandler DragEvent)
--  , onDragEnter :: f (ReactEventHandler DragEvent)
--  , onDragEnterCapture :: f (ReactEventHandler DragEvent)
--  , onDragStart :: f (ReactEventHandler DragEvent)
--  , onDragStartCapture :: f (ReactEventHandler DragEvent)
--  , onDrop :: f (ReactEventHandler DragEvent)
--  , onDropCapture :: f (ReactEventHandler DragEvent)
--  , onFocus :: f (ReactEventHandler FocusEvent)
--  , onFocusCapture :: f (ReactEventHandler FocusEvent)
--  , onGotPointerCapture :: f (ReactEventHandler PointerEvent)
--  , onGotPointerCaptureCapture :: f (ReactEventHandler PointerEvent)
--  , onMouseDown :: f (ReactEventHandler MouseEvent)
--  , onMouseDownCapture :: f (ReactEventHandler MouseEvent)
--  , onMouseEnter :: f (ReactEventHandler MouseEvent)
--  , onMouseEnterCapture :: f (ReactEventHandler MouseEvent)
--  , onMouseLeave :: f (ReactEventHandler MouseEvent)
--  , onMouseLeaveCapture :: f (ReactEventHandler MouseEvent)
--  , onMouseMove :: f (ReactEventHandler MouseEvent)
--  , onMouseMoveCapture :: f (ReactEventHandler MouseEvent)
--  , onMouseOut :: f (ReactEventHandler MouseEvent)
--  , onMouseOutCapture :: f (ReactEventHandler MouseEvent)
--  , onMouseUp :: f (ReactEventHandler MouseEvent)
--  , onMouseUpCapture :: f (ReactEventHandler MouseEvent)
--  , onPointerCancel :: f (ReactEventHandler PointerEvent)
--  , onPointerCancelCapture :: f (ReactEventHandler PointerEvent)
--  , onPointerDown :: f (ReactEventHandler PointerEvent)
--  , onPointerDownCapture :: f (ReactEventHandler PointerEvent)
--  , onPointerEnter :: f (ReactEventHandler PointerEvent)
--  , onPointerEnterCapture :: f (ReactEventHandler PointerEvent)
--  , onPointerLeave :: f (ReactEventHandler PointerEvent)
--  , onPointerLeaveCapture :: f (ReactEventHandler PointerEvent)
--  , onPointerMove :: f (ReactEventHandler PointerEvent)
--  , onPointerMoveCapture :: f (ReactEventHandler PointerEvent)
--  , onPointerOut :: f (ReactEventHandler PointerEvent)
--  , onPointerOutCapture :: f (ReactEventHandler PointerEvent)
--  , onPointerUp :: f (ReactEventHandler PointerEvent)
--  , onPointerUpCapture :: f (ReactEventHandler PointerEvent)
--  , onPaste :: f (ReactEventHandler ClipboardEvent)
--  , onPasteCapture :: f (ReactEventHandler ClipboardEvent)
--  , onScroll :: f (ReactEventHandler BaseEvent)
--  , onScrollCapture :: f (ReactEventHandler BaseEvent)
--  , onSelect :: f (ReactEventHandler BaseEvent)
--  , onSelectCapture :: f (ReactEventHandler BaseEvent)
--  , onTouchCancel :: f (ReactEventHandler TouchEvent)
--  , onTouchCancelCapture :: f (ReactEventHandler TouchEvent)
--  , onTouchEnd :: f (EffectFn1 TouchEvent Unit)
--  , onTouchEndCapture :: f (EffectFn1 TouchEvent Unit)
--  , onTouchMove :: f (ReactEventHandler TouchEvent)
--  , onTouchMoveCapture :: f (ReactEventHandler TouchEvent)
--  , onTouchStart :: f (ReactEventHandler TouchEvent)
--  , onTouchStartCapture :: f (ReactEventHandler TouchEvent)
--  , onTransitionEnd :: f (ReactEventHandler TransitionEvent)
--  , onTransitionEndCapture :: f (ReactEventHandler TransitionEvent)
--  , onWheel :: f (ReactEventHandler WheelEvent)
--  , onWheelCapture :: f (ReactEventHandler WheelEvent)
--  | r
--  )

type ARIA_Attributes r = ARIA_AttributesF Id r

type ARIA_AttributesF :: forall k. (Type -> k) -> Row k -> Row k
type ARIA_AttributesF f r =
  ( "aria-atomic" :: f Boolean
  , "aria-busy" :: f Boolean
  , "aria-checked" :: f Boolean
  , "aria-colcount" :: f Int
  , "aria-colindex" :: f Int
  , "aria-colspan" :: f Int
  , "aria-controls" :: f String
  , "aria-current" :: f String
  , "aria-describedby" :: f String
  , "aria-details" :: f String
  , "aria-disabled" :: f Boolean
  , "aria-dropeffect" :: f String
  , "aria-errormessage" :: f String
  , "aria-expanded" :: f Boolean
  , "aria-flowto" :: f String
  , "aria-grabbed" :: f Boolean
  , "aria-haspopup" :: f Boolean
  , "aria-hidden" :: f Boolean
  , "aria-invalid" :: f Boolean
  , "aria-keyshortcuts" :: f String
  , "aria-label" :: f String
  , "aria-labelledby" :: f String
  , "aria-level" :: f Int
  , "aria-live" :: f String
  , "aria-modal" :: f Boolean
  , "aria-multiline" :: f Boolean
  , "aria-multiselectable" :: f Boolean
  , "aria-orientation" :: f String
  , "aria-owns" :: f String
  , "aria-placeholder" :: f String
  , "aria-posinset" :: f Int
  , "aria-pressed" :: f Boolean
  , "aria-readonly" :: f Boolean
  , "aria-relevant" :: f String
  , "aria-required" :: f Boolean
  , "aria-roledescription" :: f String
  , "aria-rowcount" :: f Int
  , "aria-rowindex" :: f Int
  , "aria-rowspan" :: f Int
  , "aria-selected" :: f Boolean
  , "aria-setsize" :: f Int
  , "aria-sort" :: f String
  , "aria-valuemax" :: f Int
  , "aria-valuemin" :: f Int
  , "aria-valuenow" :: f Int
  , "aria-valuetext" :: f String
  | r
  )

foreign import data ReactRef :: Type

class IsReactRef a where
  reactRef :: a -> ReactRef

instance IsReactRef (React.Ref a) where
  reactRef = unsafeCoerce

else instance IsReactRef (Nullable a -> Effect Unit) where
  reactRef f = unsafeCoerce (mkEffectFn1 f)

else instance IsReactRef (a -> Effect (Effect Unit)) where
  reactRef f = unsafeCoerce (mkEffectFn1 f)
