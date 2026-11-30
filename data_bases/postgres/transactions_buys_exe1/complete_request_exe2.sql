
SET search_path TO transactions_buys_exe1;
SHOW search_path;

DO $$

DECLARE

	v_user_id INTEGER:= 1; --usuario a verificar
	v_bill_id INTEGER;
	item RECORD; --recoord guardara lo que llamemos con item.
BEGIN --1. verificar usuario
	IF NOT EXISTS (
	SELECT 1 FROM users WHERE user_id = v_user_id
	) THEN
		RAISE EXCEPTION 'user does not exists %', v_user_id;
	END IF;

	INSERT INTO bills (user_id, purchease_date, total_amount) --2. crear factura
	VALUES (v_user_id, CURRENT_DATE, 0)
	RETURNING bill_id INTO v_bill_id; --returning necesario para devolver un valor generado a raiz de.. como return
									  --into guardara donde indiquemos
									  

	INSERT INTO bill_items (bill_id, product_id, quantity) VALUES --2.1 insertar los productos de la compra
		(v_bill_id, 1,2),
		(v_bill_id, 3,1);

	--3. comprobar existencias

	FOR item IN
		SELECT product_id, quantity
		FROM bill_items
		WHERE bill_id = v_bill_id
	LOOP

		IF NOT EXISTS(
			SELECT 1
			FROM products
			WHERE product_id = item.product_id
				AND amount_in_stock >= item.quantity
		) THEN
			RAISE EXCEPTION 'Stock unsufficcient for this product id %', item.product_id;
			END IF;

		--4 hacer update del stock
		UPDATE products
		SET amount_in_stock = amount_in_stock - item.quantity
		WHERE product_id = item.product_id;
	END LOOP;

	RAISE NOTICE 'Purchease completed, bill id: %', v_bill_id;
END;
$$;