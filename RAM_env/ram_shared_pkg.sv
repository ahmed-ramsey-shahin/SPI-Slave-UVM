package ram_shared_pkg;
    integer no_test_cases = 30000;
    typedef enum logic [1:0] {
        WRITE_ADDRESS=2'd0,
        WRITE_DATA=2'd1,
        READ_ADDRESS=2'd2,
        READ_DATA=2'd3
    } operation_e;
endpackage

