//using_protected_keyword//
class parent_class;
  protected bit [31:0] tmp_addr;
  
  
  function new (bit[31:0] r_addr);
    tmp_addr=r_addr+10;
  endfunction
  
  function void display();
  $display("tmp_addr=%0d",tmp_addr);
  endfunction
endclass

class child_class extends parent_class;
  function new(bit[31:0] r_addr);
    super.new(r_addr);
  endfunction


function void incr_addr();
  tmp_addr++;
endfunction
endclass

//module
module encapsulation_1;
  initial begin
    child_class cb=new(10);
    cb.incr_addr();
    cb.display();
  end
endmodule

   

