SET search_path TO transactions_buys_exe1;
SHOW search_path;

DO $$
DECLARE
    v_bill_id INTEGER := 1;   -- Factura que se va a devolver
    item RECORD;
BEGIN
    -- 1. Verificar que la factura existe
    IF NOT EXISTS (
        SELECT 1 FROM bills WHERE bill_id = v_bill_id
    ) THEN
        RAISE EXCEPTION 'Bill is not available %', v_bill_id;
    END IF;

    -- 2. Devolver el stock de cada producto de esa factura
    FOR item IN 
        SELECT product_id, quantity 
        FROM bill_items 
        WHERE bill_id = v_bill_id
    LOOP
        UPDATE products
        SET amount_in_stock = amount_in_stock + item.quantity
        WHERE product_id = item.product_id;
    END LOOP;

    -- 3. Marcar la factura como Retornada
    UPDATE bills
    SET status = 'Returned %'
    WHERE bill_id = v_bill_id;

    RAISE NOTICE 'Returned amount and stock was updated %', v_bill_id;
END;
$$;
	
	
	

