extends AdaShape
## A script extending the abstract Ada class AdaShape.


func describe() -> String:
	return "a shape of %d sides" % sides()
