
#!/bin/bash

# UART Project - Automated Regression Testing

mkdir -p results

PASS=0
FAIL=0

run_test() {
    NAME=$1
    RTL=$2
    TB=$3

    echo ""
    echo "========================================"
    echo "Running: $NAME"
    echo "========================================"

    if iverilog -Wall -o "results/$NAME" $RTL "$TB"; then
        if vvp "results/$NAME"; then
            echo "EXECUTION COMPLETED: $NAME"
            PASS=$((PASS + 1))
        else
            echo "EXECUTION FAILED: $NAME"
            FAIL=$((FAIL + 1))
        fi
    else
        echo "COMPILATION FAILED: $NAME"
        FAIL=$((FAIL + 1))
    fi
}

run_test "tb_baud_generator" \
"src/baud_generator.v" \
"tb/tb_baud_generator.v"

run_test "tb_uart_tx" \
"src/uart_tx.v" \
"tb/tb_uart_tx.v"

run_test "tb_uart_rx" \
"src/uart_rx.v" \
"tb/tb_uart_rx.v"

run_test "tb_uart_top" \
"src/baud_generator.v src/uart_tx.v src/uart_rx.v src/uart_top.v" \
"tb/tb_uart_top.v"

run_test "tb_uart_rx_error" \
"src/uart_rx.v" \
"tb/tb_uart_rx_error.v"

run_test "tb_uart_reset" \
"src/baud_generator.v src/uart_tx.v src/uart_rx.v src/uart_top.v" \
"tb/tb_uart_reset.v"

run_test "tb_uart_rx_false_start" \
"src/uart_rx.v" \
"tb/tb_uart_rx_false_start.v"

echo ""
echo "========================================"
echo "FINAL REGRESSION SUMMARY"
echo "========================================"
echo "Tests executed: $((PASS + FAIL))"
echo "Execution completed: $PASS"
echo "Compilation/Execution failures: $FAIL"
echo "========================================"

if [ "$FAIL" -eq 0 ]; then
    echo "REGRESSION SCRIPT COMPLETED WITHOUT ERRORS"
else
    echo "REGRESSION SCRIPT DETECTED FAILURES"
    exit 1
fi

