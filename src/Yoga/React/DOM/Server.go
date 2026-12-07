package ffi

import "github.com/i-am-the-slime/purescript-react-go-ssr/react"

func RenderToString(node react.Node) string {
	return react.RenderToString(node)
}

func RenderToStaticMarkup(node react.Node) string {
	return react.RenderToStaticMarkup(node)
}
