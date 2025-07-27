<!-- Use this file to provide workspace-specific custom instructions to Copilot. For more details, visit https://code.visualstudio.com/docs/copilot/copilot-customization#_use-a-githubcopilotinstructionsmd-file -->

# Music Practice Management Application

This is a Ruby on Rails application for managing music practice sessions, performances, and musician coordination.

## Key Features
- Practice scheduling system
- Song management with key tracking
- Performance tracking
- Donation payment tracking
- User authentication for musicians

## Database Models
- Users (musicians)
- Songs (with keys and difficulty levels)
- Practices (scheduled sessions)
- Performances (events)
- UserSongs (tracks which songs users have sung and in what keys)
- Donations (payment tracking)

## Development Notes
- Uses PostgreSQL as the primary database
- Designed for deployment on cloud services like Heroku or Railway
- Focus on clean, maintainable Rails conventions
- Mobile-responsive design for musicians on the go
