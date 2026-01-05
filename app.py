from flask import Flask

app = Flask(__name__)

@app.route('/about-me')
def about_me():
    return "證偉會影分身的文字"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
