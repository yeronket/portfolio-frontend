#!/bin/bash

# Portfolio Management Script
# Usage: ./portfolio.sh [start|stop|status|restart]

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

function show_banner() {
    echo -e "${BLUE}"
    echo "╔═══════════════════════════════════════╗"
    echo "║     Portfolio Management Tool         ║"
    echo "╚═══════════════════════════════════════╝"
    echo -e "${NC}"
}

function check_status() {
    echo -e "${YELLOW}📊 Checking server status...${NC}\n"
    
    # Check backend
    if lsof -ti:3001 > /dev/null 2>&1; then
        echo -e "${GREEN}✅ Backend is running on port 3001${NC}"
        PROJECTS=$(curl -s http://localhost:3001/api/projects 2>/dev/null | python3 -c "import sys, json; print(len(json.load(sys.stdin)))" 2>/dev/null)
        if [ ! -z "$PROJECTS" ]; then
            echo -e "   ${GREEN}✅ API working! Found $PROJECTS projects${NC}"
        fi
    else
        echo -e "${RED}❌ Backend is NOT running${NC}"
    fi
    
    # Check frontend
    if lsof -ti:5173 > /dev/null 2>&1; then
        echo -e "${GREEN}✅ Frontend is running on port 5173${NC}"
        echo -e "   ${BLUE}🌐 Open: http://localhost:5173${NC}"
    else
        echo -e "${RED}❌ Frontend is NOT running${NC}"
    fi
    
    # Check database
    if [ -f "server/database.sqlite" ]; then
        SIZE=$(ls -lh server/database.sqlite | awk '{print $5}')
        echo -e "${GREEN}✅ Database exists (Size: $SIZE)${NC}"
    else
        echo -e "${RED}❌ Database file not found!${NC}"
    fi
    echo ""
}

function start_servers() {
    echo -e "${YELLOW}🚀 Starting portfolio servers...${NC}\n"
    
    # Check if already running
    if lsof -ti:3001 > /dev/null 2>&1 || lsof -ti:5173 > /dev/null 2>&1; then
        echo -e "${YELLOW}⚠️  Servers are already running!${NC}"
        check_status
        echo -e "${YELLOW}💡 Use './portfolio.sh restart' to restart${NC}"
        return 1
    fi
    
    echo -e "${BLUE}📦 Starting backend server...${NC}"
    cd server
    npm start > /dev/null 2>&1 &
    BACKEND_PID=$!
    cd ..
    
    sleep 3
    
    echo -e "${BLUE}🎨 Starting frontend server...${NC}"
    npm run dev:frontend > /dev/null 2>&1 &
    FRONTEND_PID=$!
    
    sleep 2
    
    echo ""
    check_status
    
    echo -e "${GREEN}✨ Servers started successfully!${NC}"
    echo -e "${YELLOW}⚠️  Keep this terminal open or use Ctrl+Z then 'bg' to run in background${NC}"
    echo -e "${YELLOW}💡 Or use './start-backend-forever.sh' for permanent backend${NC}\n"
}

function stop_servers() {
    echo -e "${YELLOW}🛑 Stopping portfolio servers...${NC}\n"
    
    # Stop backend
    if lsof -ti:3001 > /dev/null 2>&1; then
        echo -e "${BLUE}Stopping backend...${NC}"
        lsof -ti:3001 | xargs kill -9 2>/dev/null
        echo -e "${GREEN}✅ Backend stopped${NC}"
    fi
    
    # Stop frontend
    if lsof -ti:5173 > /dev/null 2>&1; then
        echo -e "${BLUE}Stopping frontend...${NC}"
        lsof -ti:5173 | xargs kill -9 2>/dev/null
        echo -e "${GREEN}✅ Frontend stopped${NC}"
    fi
    
    echo -e "\n${GREEN}✅ All servers stopped${NC}\n"
}

function restart_servers() {
    stop_servers
    sleep 2
    start_servers
}

function show_help() {
    show_banner
    echo "Usage: ./portfolio.sh [command]"
    echo ""
    echo "Commands:"
    echo "  start     - Start both frontend and backend servers"
    echo "  stop      - Stop all running servers"
    echo "  status    - Check server status"
    echo "  restart   - Restart all servers"
    echo "  help      - Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./portfolio.sh start"
    echo "  ./portfolio.sh status"
    echo ""
    echo "Quick Tips:"
    echo "  • Use 'npm run dev' for easier development"
    echo "  • Keep terminal open while working"
    echo "  • Check HOW_TO_START.md for more info"
    echo ""
}

# Main script
show_banner

case "$1" in
    start)
        start_servers
        ;;
    stop)
        stop_servers
        ;;
    status)
        check_status
        ;;
    restart)
        restart_servers
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        echo -e "${YELLOW}No command specified. Checking status...${NC}\n"
        check_status
        echo ""
        echo "Use './portfolio.sh help' for available commands"
        echo "Quick start: npm run dev"
        echo ""
        ;;
esac
