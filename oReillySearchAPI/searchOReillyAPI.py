import requests
import argparse

class OReillyAPISearch:
    """
    A class to search through O'Reilly's Database using its API to return books
    on a topic
    """

    """
    Init the class with parameters
    """
    def __init__(self, limit:int = 25):
        self.limit = limit
        self.api = "https://learning.oreilly.com/api/v2/"

    def search(self, query):
        call = "{}search/?query={}&limit={}".format(self.api,
                                                     query,
                                                     self.limit)
        books = requests.get(call)
        if books.status_code == 200:
            book_lines = books.iter_lines()
            for line in book_lines:
                print(line)
            print(len(list(book_lines)))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument('-l',
                        '--limit',
                        type=int,
                        default=25,
                        help="The max number of books to return")
    parser.add_argument('-q',
                        '--query',
                        type=str,
                        default="Platform Engineering",
                        help="What to search for.")

    args = parser.parse_args()

    seek = OReillyAPISearch(args.limit)

    seek.search(args.query)
