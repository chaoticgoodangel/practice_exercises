# According to Wikipedia's article: "The Game of Life, also known simply as Life, is a cellular automaton 
# devised by the British mathematician John Horton Conway in 1970."

# The board is made up of an m x n grid of cells, where each cell has an initial state: live (represented
# by a 1) or dead (represented by a 0). Each cell interacts with its eight neighbors (horizontal, vertical, 
# diagonal) using the following four rules (taken from the above Wikipedia article):

#     Any live cell with fewer than two live neighbors dies as if caused by under-population.
#     Any live cell with two or three live neighbors lives on to the next generation.
#     Any live cell with more than three live neighbors dies, as if by over-population.
#     Any dead cell with exactly three live neighbors becomes a live cell, as if by reproduction.

# The next state of the board is determined by applying the above rules simultaneously to every cell in the 
# current state of the m x n grid board. In this process, births and deaths occur simultaneously.

# Given the current state of the board, update the board to reflect its next state.

# Note that you do not need to return anything.

def play_game(board, turns):
    for i in range(turns):
        board = play_turn(board)
    print_board(board)

def print_board(board):
    for line in board:
        print(line)

def play_turn(board):
    board = create_next_state(board)
    board = correct_placeholders(board)
    return board

def create_next_state(board):
    for y in range(len(board)):
        for x in range(len(board[y])):
            live_neighbors = count_live_neighbors(y, x, board)
            if board[y][x] == 0:
                if live_neighbors == 3:
                    board[y][x] += 2
            else:
                # if neighbors < 2 || > 3, do nothing
                if 2 < live_neighbors < 4:
                    board[y][x] += 2
    return board

def correct_placeholders(board):
    for y in range(len(board)):
        for x in range(len(board[y])):
            # board[y][x] = 1 if board[y][x] > 1 else 0
            if board[y][x] > 1:
                board[y][x] = 1
            else: 
                board[y][x] = 0
    return board
                
def count_live_neighbors(y, x, board):
    count = 0
    # left
    if x - 1 >= 0:
        count += board[y][x - 1] % 2
    # right
    if x + 1 < len(board[y]):
        count += board[y][x + 1] % 2
    # up
    if y - 1 >= 0:
        count += board[y - 1][x] % 2
    # down
    if y + 1 < len(board):
        count += board[y + 1][x] % 2
    return count

play_game([[0,1,0],[0,0,1],[1,1,1],[0,0,0]], 1)