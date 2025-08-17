from flask import request, jsonify
from sqlalchemy.exc import IntegrityError
from sqlalchemy import Numeric

@app.route('/api/products', methods=['POST'])
def create_product():
    data = request.json or {}



    # Optional fields with defaults
    price = float(data.get('price', 0.0))  # default 0.0
    warehouse_id = data.get('warehouse_id')
    initial_quantity = data.get('initial_quantity', 0)

    try:
        # Start a transaction
        product = Product(
            name=data['name'],
            sku=data['sku'],
            price=price  
        )
        db.session.add(product)
        db.session.flush()  

       
        if warehouse_id is not None:
            if initial_quantity < 0:
                return jsonify({"error": "Quantity cannot be negative"}), 400

            inventory = Inventory(
                product_id=product.id,
                warehouse_id=warehouse_id,
                quantity=initial_quantity
            )
            db.session.add(inventory)

        db.session.commit()

    except IntegrityError:
        db.session.rollback()
        return jsonify({"error": "SKU must be unique"}), 409

    except Exception as e:
        db.session.rollback()
        return jsonify({"error": str(e)}), 500

    return jsonify({
        "message": "Product created",
        "product_id": product.id
    }), 201
