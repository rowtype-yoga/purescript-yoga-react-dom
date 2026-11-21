module Test.Events where

import Prelude

import Effect.Class (liftEffect)
import Effect.Ref as Ref
import Test.Spec (Spec, describe, it)
import Test.Spec.Assertions (shouldEqual)
import Unsafe.Coerce (unsafeCoerce)
import Yoga.React.DOM.Events (FormEvent, MouseEvent, RawEvent, clientX, targetValue, wrapHandler)

-- A handler is given the raw React event; these stand in for one.
mouseEvent :: RawEvent
mouseEvent = unsafeCoerce { clientX: 5.0, clientY: 9.0 }

formEvent :: RawEvent
formEvent = unsafeCoerce { target: { value: "typed!" } }

spec :: Spec Unit
spec = describe "typed events" do

  it "a bare Effect Unit handler ignores the event" do
    seen <- Ref.new 0 # liftEffect
    let handle = wrapHandler @MouseEvent (Ref.write 1 seen)
    handle mouseEvent # liftEffect
    result <- Ref.read seen # liftEffect
    result `shouldEqual` 1

  it "a typed MouseEvent handler reads clientX soundly" do
    seen <- Ref.new 0.0 # liftEffect
    let handle = wrapHandler @MouseEvent \event -> Ref.write (clientX event) seen
    handle mouseEvent # liftEffect
    result <- Ref.read seen # liftEffect
    result `shouldEqual` 5.0

  it "a bare String handler on a form extracts target.value" do
    seen <- Ref.new "" # liftEffect
    let handle = wrapHandler @FormEvent (\entered -> Ref.write entered seen)
    handle formEvent # liftEffect
    result <- Ref.read seen # liftEffect
    result `shouldEqual` "typed!"

  it "a typed FormEvent handler reads targetValue soundly" do
    seen <- Ref.new "" # liftEffect
    let handle = wrapHandler @FormEvent \event -> Ref.write (targetValue event) seen
    handle formEvent # liftEffect
    result <- Ref.read seen # liftEffect
    result `shouldEqual` "typed!"

-- Note: a category mismatch is a compile error, so it cannot appear as a
-- passing test. `wrapHandler @MouseEvent \event -> log (key event)` does not
-- compile — `key` needs a KeyboardEvent, and onClick only Handles MouseEvent.
