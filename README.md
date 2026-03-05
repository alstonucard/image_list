##### Non-Optimise Part #####
 The non-optimise version, is using listview with a pre-generate a long list of 1000 of Image.network widget. This may happen

 - Memory usage because of generate all 1000 widget at the same time.
 - downloading all 1000 image even not yet scroll until bottom.
 - Scrolling too fast may cause ui look weird and laggy.

##### Optimise Part #####
 Afterr optimise, the perforrmance would be better compare to non-optimise part because of:
 - Using liseview.builder, to build the visible items only, so can minimise usage of memory.
 - cachhednetworkimage to prevent redundant download image so can improve scrolling performance.