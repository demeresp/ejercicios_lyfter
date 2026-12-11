SET search_path TO transactions_buys_exe1;

DO $$

DECLARE
	v_bill_id INTEGER :=1
	item RECORD;	
BEGIN
	IF NOT EXISTS (
		SELECT 1 FROM bills WHERE bill_id = v_bill_id AND status = 'Pending';
	) THEN
		RAISE EXCEPTION 'Bill is still pending', v_bill_id;
	END IF;

	FOR item IN
		SELECT product_id, quantity
		FROM bill_items
		WHERE bill_id = v_bill_id;
			AND delivered = FALSE

	LOOP
		UPDATE products
		SET amount_in_stock = amount_in_stock + item.quantity
		WHERE v_bill_id = item.products_id;
	END LOOP;

	UPDATE bills
	SET status = 'Cancelled'
	WHERE bill_id = v_bill_id

	RAISE NOTICE 'Returned amount in stock and bill was updaed as cancelled'
	
END;
$$;
	
	
	
	

	
	

	

	
	
		
	
	

