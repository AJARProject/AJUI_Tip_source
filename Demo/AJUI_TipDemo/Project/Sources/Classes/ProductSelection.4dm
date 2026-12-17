Class extends EntitySelection

Function lowStock() : cs.ProductSelection
	return This.query("stock < :1"; 5)
