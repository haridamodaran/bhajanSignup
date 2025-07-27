# Music Practice Hub

A Ruby on Rails application for managing music practice sessions, performances, and musician coordination.

## Features

- **Practice Scheduling**: Schedule and manage practice sessions
- **Song Management**: Track songs with their keys and difficulty levels
- **Performance Tracking**: Manage performances and setlists
- **User Song History**: Keep track of which songs users have sung and in what keys
- **Donation Tracking**: Monitor suggested donations and payments

## Setup Status

✅ **Ruby 3.4.5** - Installed and working  
✅ **Rails 8.0.2** - Installed and working  
✅ **SQLite Database** - Configured for development  
✅ **Application Created** - Basic Rails structure ready  

## Quick Start

To run the application:

```bash
# Start the development server
rails server

# Open your browser to:
# http://localhost:3000
```

## Database Setup

Currently using SQLite for development (easier setup on Windows).
- Development database: `storage/development.sqlite3`
- Test database: `storage/test.sqlite3`

## Next Steps

Ready to start building features:
1. Generate models for Users, Songs, Practices, etc.
2. Set up authentication (using Devise gem)
3. Create controllers and views
4. Add styling with Bootstrap or Tailwind CSS
5. Deploy to cloud service (can switch to PostgreSQL for production)

## Ruby version

Ruby 3.4.5

## System dependencies

- Ruby 3.4.5+
- Rails 8.0.2+
- SQLite3 (for development)

## Configuration

Database configuration is in `config/database.yml`

## Database creation

```bash
rails db:create
```

## Database initialization

```bash
rails db:migrate
```

## How to run the test suite

```bash
rails test
```

## Deployment instructions

For production deployment, you can switch back to PostgreSQL by updating the Gemfile and database.yml configuration.
