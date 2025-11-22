# Branch Structure Guide

This repository uses a branch-based structure for organizing backend and frontend development.

## Branch Overview

- **`main`** - Main branch containing the complete full-stack application
- **`backend`** - Branch for backend development and features
- **`frontend`** - Branch for frontend development and features

## Branch Structure

```
main (full-stack)
├── backend (backend development)
│   ├── feature/auth-improvements
│   ├── feature/swagger-enhancements
│   └── bugfix/api-error-handling
└── frontend (frontend development)
    ├── feature/responsive-navbar
    ├── feature/edit-delete-workouts
    └── bugfix/ui-fixes
```

## Working with Backend Branch

### Switch to backend branch
```bash
git checkout backend
```

### Create a feature branch for backend work
```bash
git checkout backend
git checkout -b feature/your-backend-feature
# Make your changes
git add .
git commit -m "Add backend feature"
git push origin feature/your-backend-feature
```

### Merge backend feature back to backend branch
```bash
git checkout backend
git merge feature/your-backend-feature
git push origin backend
```

### Merge backend changes to main
```bash
git checkout main
git merge backend
git push origin main
```

## Working with Frontend Branch

### Switch to frontend branch
```bash
git checkout frontend
```

### Create a feature branch for frontend work
```bash
git checkout frontend
git checkout -b feature/your-frontend-feature
# Make your changes
git add .
git commit -m "Add frontend feature"
git push origin feature/your-frontend-feature
```

### Merge frontend feature back to frontend branch
```bash
git checkout frontend
git merge feature/your-frontend-feature
git push origin frontend
```

### Merge frontend changes to main
```bash
git checkout main
git merge frontend
git push origin main
```

## Recommended Workflow

### For Backend Development:
1. Work on `backend` branch or create feature branches from it
2. Test your backend changes
3. Merge feature branches to `backend` when complete
4. Periodically merge `backend` to `main` to keep main updated

### For Frontend Development:
1. Work on `frontend` branch or create feature branches from it
2. Test your frontend changes
3. Merge feature branches to `frontend` when complete
4. Periodically merge `frontend` to `main` to keep main updated

### For Full-Stack Features:
1. Work directly on `main` or create feature branches from `main`
2. Coordinate changes that affect both frontend and backend

## Example: Creating a Backend Feature

```bash
# Start from backend branch
git checkout backend

# Create feature branch
git checkout -b feature/add-new-endpoint

# Make your changes to backend files
# ... edit backend files ...

# Commit changes
git add backend/
git commit -m "Add new API endpoint"

# Push feature branch
git push origin feature/add-new-endpoint

# When ready, merge to backend
git checkout backend
git merge feature/add-new-endpoint
git push origin backend

# Then merge to main
git checkout main
git merge backend
git push origin main
```

## Example: Creating a Frontend Feature

```bash
# Start from frontend branch
git checkout frontend

# Create feature branch
git checkout -b feature/add-new-component

# Make your changes to frontend files
# ... edit src/ files ...

# Commit changes
git add src/
git commit -m "Add new React component"

# Push feature branch
git push origin feature/add-new-component

# When ready, merge to frontend
git checkout frontend
git merge feature/add-new-component
git push origin frontend

# Then merge to main
git checkout main
git merge frontend
git push origin main
```

## Keeping Branches in Sync

### Update backend branch with latest from main
```bash
git checkout backend
git merge main
```

### Update frontend branch with latest from main
```bash
git checkout frontend
git merge main
```

### Update main with latest from both branches
```bash
git checkout main
git merge backend
git merge frontend
```

## Current Branch Status

- **main**: Contains the complete application (backend + frontend)
- **backend**: Separate branch for backend development
- **frontend**: Separate branch for frontend development

## Tips

1. **Always pull latest changes** before creating feature branches
2. **Keep feature branches small** and focused on one feature
3. **Merge frequently** to avoid large merge conflicts
4. **Test thoroughly** before merging to main
5. **Use descriptive branch names** like `feature/`, `bugfix/`, `hotfix/`

