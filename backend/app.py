from flask import Flask, render_template

app = Flask(
    __name__,
    template_folder="../frontend/templates",
    static_folder="../frontend/static"
)

@app.route("/")
def catalog():
    return render_template("catalog.html", product_name="Тест текст")

if __name__ == "__main__":
    app.run(debug=True)