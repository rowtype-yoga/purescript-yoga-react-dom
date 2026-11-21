import React from "react";

const valueExtractors = {
  onChange: (e) => e?.target?.value ?? e,
  onInput:  (e) => e?.target?.value ?? e,
}

function wrapHandler(key, fn) {
  if (fn && fn.__rawEvent) return (e) => fn(e)()  // rawEvent — caller asked for the event
  const arity = fn.length
  if (arity === 0) return fn  // Effect Unit — React passes event as extra arg, JS ignores it
  const extract = valueExtractors[key]
  if (extract) return (e) => fn(extract(e))()
  return (e) => fn(e)()       // a -> Effect Unit — pass raw event
}

// Tag a handler so wrapHandler hands it the raw event instead of the extracted value.
export const rawEvent = (fn) => { fn.__rawEvent = true; return fn }

export const targetValue = (e) => e?.target?.value ?? ""
export const targetChecked = (e) => e?.target?.checked ?? false

function wrapEventHandlers(props) {
  let result = null
  for (const key of Object.keys(props)) {
    const val = props[key]
    if (key.startsWith('on') && typeof val === 'function') {
      if (!result) result = { ...props }
      result[key] = wrapHandler(key, val)
    }
  }
  return result ?? props
}

export const unsafeWithChildrenImpl = (children, props) => { props.children = children; return props }
export const modifyIfDefinedImpl = (key, fn, obj) => {
    if (!obj.hasOwnProperty(key)) return obj
    return {...obj, [key]: fn(obj[key])}
}
export const createElementImpl = (name, rawProps, children) => {
    const props = wrapEventHandlers(rawProps)
    if (typeof children === undefined || children == null || children.length === 0) return React.createElement(name, props)
    if (!Array.isArray(children)) return React.createElement(name, props, children)
    return React.createElement(name, props, ...children)
}

export const createElementNoKidsImpl = (name, rawProps) =>
  React.createElement(name, wrapEventHandlers(rawProps))

export const mergeStyles = (styles) => Object.assign.apply(null, [{}].concat(styles))
