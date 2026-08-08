module sequence_detector_tb;

reg clk;
reg reset;
reg din;

wire detected;


sequence_detector DUT(
    .clk(clk),
    .reset(reset),
    .din(din),
    .detected(detected)
);


always #5 clk = ~clk;


initial
begin

    $dumpfile("dump.vcd");
    $dumpvars(0, sequence_detector_tb);


    clk = 0;
    reset = 1;
    din = 0;

    #10 reset = 0;


    // Input sequence: 1011011

    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;

    #10 din = 0;
    #10 din = 1;
    #10 din = 1;


    #20 $finish;

end


initial
begin
    $monitor("Time=%0t Input=%b Output=%b",
              $time,din,detected);
end

endmodule
