package ffi

import "github.com/i-am-the-slime/purescript-react-go-ssr/react"

// CSS is a record of CSS properties, as react.Props reads it.
type CSS = any

func CreateElementImpl[Component, Props, Children any](component Component, props Props, children Children) react.Node {
	return react.CreateElement(component, props, children)
}

func CreateElementNoKidsImpl[Component, Props any](component Component, props Props) react.Node {
	return react.CreateElement(component, props, nil)
}

func MergeStyles(styles []CSS) CSS {
	return react.Merge(styles)
}

// SyntheticEvent is a React event. The server dispatches none.
type SyntheticEvent struct{}

func RawEvent(handler func(SyntheticEvent), value string) {}

func TargetValue(event SyntheticEvent) string {
	return ""
}

func TargetChecked(event SyntheticEvent) bool {
	return false
}
