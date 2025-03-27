# Bibliophile

Bibliophile is a web application that helps book lovers manage their personal library, track their reading progress, and discover new books. Built with Ruby on Rails and modern web technologies, it provides a seamless experience for organizing your book collection and sharing your reading journey.

## Features

- Personal library management
- Book tracking and reading progress
- Integration with OpenLibrary for book information
- User authentication and profiles
- Modern, responsive interface

## Prerequisites

- Ruby 2.7.6
- Rails 7.1.2
- SQLite3
- Redis (for Action Cable)

## Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/bibliophile.git
cd bibliophile
```

2. Install dependencies:
```bash
bundle install
```

3. Set up the database:
```bash
rails db:create db:migrate
```

4. Start the Redis server (required for Action Cable):
```bash
redis-server
```

## Running the Application

1. Start the Rails server:
```bash
rails server
```

2. Visit `http://localhost:3000` in your browser

## Development

The application uses several key technologies:

- **Ruby on Rails**: The main web framework
- **Devise**: For user authentication
- **Turbo & Stimulus**: For enhanced interactivity
- **OpenLibrary**: For book information integration
- **SQLite3**: For the database
- **Redis**: For Action Cable

## Testing

To run the test suite:
```bash
rails test
```

## Deployment

The application includes a Dockerfile and Procfile for containerization and deployment. You can deploy it to any platform that supports Docker or Ruby on Rails applications.

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
