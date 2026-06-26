from flask import Flask, jsonify, request
from flask_cors import CORS
from supabase_client import supabase
import requests
import time

app = Flask(__name__)
CORS(app)

@app.route('/register', methods=['POST'])
def register():

    try:
        data = request.json

        name = data["name"]
        email = data["email"]
        password = data["password"]
        userType = data["userType"]

        existing = supabase.table("users") \
            .select("*") \
            .eq("email", email) \
            .execute()

        if len(existing.data) > 0:

            return jsonify({

                "message":
                "Email already registered"

            }), 400

        supabase.table("users").insert({

            "name": name,
            "email": email,
            "password": password,
            "userType": userType

        }).execute()

        return jsonify({

            "message":
            "User registered"

        })

    except Exception as e:

        return jsonify({

            "message":
            str(e)

        }), 500
    
@app.route('/login',
           methods=['POST'])
def login():

    data = request.json

    email = data["email"]
    password = data["password"]

    # Check empty
    if not email or not password:

        return jsonify({
            "message":
            "Please enter email and password"
        }), 400

    # Find user
    result = supabase.table("users") \
        .select("*") \
        .eq("email", email) \
        .execute()

    # Email doesn't exist
    if len(result.data) == 0:

        return jsonify({
            "message":
            "Email does not exist"
        }), 401

    user = result.data[0]

    # Wrong password
    if user["password"] != password:

        return jsonify({
            "message":
            "Incorrect password"
        }), 401

    # Success
    return jsonify({

        "message":
        "Login successful",

        "userType":
        user["userType"],

        "user_id":
        user["id"]
    })   

@app.route('/products', methods=['GET'])
def get_products():
    response = supabase.table("Products").select("*").execute()
    return jsonify(response.data)



@app.route('/seller-products/<seller_id>', methods=['GET'])
def get_seller_products(seller_id):

    response = supabase.table("Products") \
        .select("*") \
        .eq("seller_id", seller_id) \
        .execute()
    return jsonify(response.data)

@app.route('/getproducts/<string:product_id>',
           methods=['GET'])

def get_product(product_id):

    response = supabase.table("Products") \
        .select("*") \
        .eq("id", product_id) \
        .single() \
        .execute()

    return jsonify(response.data)


@app.route('/updateproducts/<string:product_id>',
           methods=['PUT'])

def update_product(product_id):

    data = request.json

    supabase.table("Products") \
        .update({

            "title": data["title"],
            "description":
                data["description"],
            "brand": data["brand"],
            "material":
                data["material"],
            "color": data["color"],
            "price": data["price"],
            "category": data["category"],
            "weight": data["weight"],
            "maxWeight": data["maxWeight"],
            "width": data["width"],
            "height": data["height"],
            "depth": data["depth"],

        }) \
        .eq("id", product_id) \
        .execute()

    return jsonify({
        "message":
            "Product updated"
    })

@app.route('/deleteproducts/<product_id>',
           methods=['DELETE'])
def delete_product(product_id):

    try:

        supabase.table("Products") \
            .delete() \
            .eq("id", product_id) \
            .execute()

        return jsonify({

            "message":
            "Product deleted"

        })

    except Exception as e:

        return jsonify({

            "message":
            str(e)

        }), 500


@app.route('/add_product',
           methods=['POST'])

def add_product():

    try:

        data = request.json

        supabase.table("Products") \
            .insert({

                "title":
                    data["title"],

                "description":
                    data["description"],

                "price":
                    data["price"],

                "brand":
                    data["brand"],

                "material":
                    data["material"],

                "color":
                    data["color"],

                "category":
                    data["category"],

                "weight":
                    data["weight"],

                "maxWeight":
                    data["maxWeight"],

                "width":
                    data["width"],

                "height":
                    data["height"],
                
                "depth":
                    data["depth"],

                "image":
                    data["image"],

                "model_3d":
                    data["model_3d"],

                "seller_id":
                    data["seller_id"],
                    


            }) \
            .execute()

        return jsonify({
            "message":
                "Product added"
        })

    except Exception as e:

        return jsonify({
            "message": str(e)
        }), 500

@app.route('/add_to_cart', methods=['POST'])
def add_to_cart():

    try:

        data = request.json

        print("Received:", data)

        user_id = data.get("user_id")
        product_id = data.get("product_id")

        if not user_id or not product_id:
            return jsonify({
                "message":"Missing data"
            }),400


        existing = supabase.table("cart") \
            .select("*") \
            .eq("user_id", user_id) \
            .eq("product_id", product_id) \
            .execute()

        print("Existing:", existing.data)


        if len(existing.data) > 0:

            current_qty = existing.data[0]["quantity"]

            supabase.table("cart") \
                .update({

                    "quantity":
                        current_qty + 1

                }) \
                .eq("user_id", user_id) \
                .eq("product_id", product_id) \
                .execute()

        else:

            supabase.table("cart") \
                .insert({

                    "user_id": user_id,
                    "product_id": product_id,
                    "quantity": 1

                }) \
                .execute()


        return jsonify({
            "message":
                "Added to cart"
        })


    except Exception as e:

        print("ERROR:", e)

        return jsonify({
            "message": str(e)
        }),500

@app.route('/cart/<string:user_id>',
           methods=['GET'])

def get_cart(user_id):

    response = supabase.table("cart") \
        .select(
            "id, quantity, Products(*)"
        ) \
        .eq("user_id", user_id) \
        .execute()

    return jsonify(response.data)

@app.route('/update_cart_quantity',
           methods=['PUT'])
def update_cart_quantity():

    try:

        data=request.json

        user_id=data["user_id"]
        product_id=data["product_id"]
        action=data["action"]

        existing=supabase.table("cart")\
            .select("*")\
            .eq("user_id",user_id)\
            .eq("product_id",product_id)\
            .execute()


        if len(existing.data)==0:

            return jsonify({
                "message":"Item not found"
            }),404

        quantity=existing.data[0]["quantity"]

        print("Current quantity:",quantity)


        if action=="add":

            quantity+=1


        elif action=="minus":

            quantity-=1


        print("New quantity:",quantity)


        if quantity<=0:

            supabase.table("cart")\
                .delete()\
                .eq("user_id",user_id)\
                .eq("product_id",product_id)\
                .execute()

        else:

            supabase.table("cart")\
                .update({

                    "quantity":quantity

                })\
                .eq("user_id",user_id)\
                .eq("product_id",product_id)\
                .execute()


        return jsonify({

            "message":"Updated",

            "quantity":quantity
        })


    except Exception as e:

        print(e)

        return jsonify({

            "message":str(e)

        }),500


@app.route('/delete_cart_item',
           methods=['DELETE'])
def delete_cart_item():

    data=request.json

    supabase.table("cart")\
        .delete()\
        .eq("user_id",data["user_id"])\
        .eq("product_id",data["product_id"])\
        .execute()

    return jsonify({
        "message":"Deleted"
    })


@app.route('/checkout/<string:user_id>',
           methods=['DELETE'])

def checkout(user_id):

    supabase.table("cart")\
        .delete()\
        .eq("user_id",user_id)\
        .execute()

    return jsonify({
        "message":"Checkout successful"
    })

@app.route('/profile/<string:user_id>',
           methods=['GET'])

def get_profile(user_id):

    response=supabase.table("users")\
        .select("*")\
        .eq("id",user_id)\
        .single()\
        .execute()

    return jsonify(response.data)



@app.route('/update_profile/<string:user_id>',
           methods=['PUT'])

def update_profile(user_id):

    data=request.json

    supabase.table("users")\
        .update({

            "name":data["name"],
            "phone":data["phone"],
            "address":data["address"]

        })\
        .eq("id",user_id)\
        .execute()

    return jsonify({
        "message":"Profile updated"
    })

@app.route('/generate3d',
           methods=['POST'])

def generate3d():

    try:

        data=request.json

        image_url=data["image_url"]

        API_KEY="msy_mJwqU6nl2UFnBP1urDsG8POzXEtY71xTFzq7"

        headers={

            "Authorization":
            f"Bearer {API_KEY}",

            "Content-Type":
            "application/json"
        }

        payload={

            "image_url":
            image_url
        }

        response=requests.post(

            "https://api.meshy.ai/openapi/v1/image-to-3d",

            json=payload,

            headers=headers
        )

        return jsonify(
            response.json()
        )

    except Exception as e:

        return jsonify({

            "message":
            str(e)

        }),500


@app.route('/check3d/<task_id>',
           methods=['GET'])

def check3d(task_id):

    try:

        API_KEY = "msy_mJwqU6nl2UFnBP1urDsG8POzXEtY71xTFzq7"

        headers = {

            "Authorization":
            f"Bearer {API_KEY}"

        }

        response = requests.get(

            f"https://api.meshy.ai/openapi/v1/image-to-3d/{task_id}",

            headers=headers
        )

        return jsonify(
            response.json()
        )

    except Exception as e:

        return jsonify({

            "message":
            str(e)

        }), 500


@app.route('/wait3d/<task_id>',
           methods=['GET'])

def wait3d(task_id):


    API_KEY = "msy_mJwqU6nl2UFnBP1urDsG8POzXEtY71xTFzq7"

    headers = {

        "Authorization":
        f"Bearer {API_KEY}"
    }

    while True:

        response = requests.get(

            f"https://api.meshy.ai/openapi/v1/image-to-3d/{task_id}",

            headers=headers
        )

        data = response.json()

        print("Status:", data["status"])

        if data["status"] == "SUCCEEDED":

            try:

                glb_url = data["model_urls"]["glb"]

                glb_response = requests.get(
                    glb_url
                )

                filename = f"{task_id}.glb"

                print("Downloading GLB...")
                print(glb_url)

                file_size_mb = len(
                    glb_response.content
                ) / 1024 / 1024

                print(
                    f"GLB Size: {file_size_mb:.2f} MB"
                )

                supabase.storage \
                    .from_("3d-models") \
                    .upload(

                        path=filename,

                        file=glb_response.content,

                        file_options={
                            "content-type":
                            "model/gltf-binary"
                        }
                    )

                public_url = supabase.storage \
                    .from_("3d-models") \
                    .get_public_url(
                        filename
                    )

                return jsonify({

                    "model_url":
                    public_url

                })

            except Exception as e:

                print("Upload Error:")
                print(str(e))

                return jsonify({

                    "message":
                    f"Upload failed: {str(e)}"

                }), 500

        elif data["status"] == "FAILED":

            return jsonify({

                "message":
                "Generation failed"

            }),500

        time.sleep(5)

@app.route('/recommend/<product_id>')
def recommend(product_id):

    try:

        product = supabase.table("Products") \
            .select("*") \
            .eq("id", product_id) \
            .execute()
        
        current = product.data[0]
        category = current["category"]
        material = current["material"]
        color = current["color"]
        price = current["price"]

        products = supabase.table("Products") \
            .select("*") \
            .neq("id", product_id) \
            .execute()
        
        recommendations = []

        for p in products.data:

            score = 0
            if p["category"] == category:
                score += 4
            if p["material"] == material:
                score += 3
            if p["color"] == color:
                score += 2
            if abs(p["price"] - price) <= 50:
                score += 1

            p["score"] = score

            recommendations.append(p)

        recommendations.sort(
            key=lambda x: x["score"], reverse=True
        )

        return jsonify(recommendations[:5])
    
    except Exception as e:
        return jsonify({
            "message": str(e)
        }), 500


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)