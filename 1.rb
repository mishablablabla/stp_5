sum3 = ->(a,b,c) { a + b + c }

def curry3(fn)
  ->(*args_so_far) {
    if args_so_far.size > 3
      raise ArgumentError, "забагато аргументів"
    elsif args_so_far.size == 3
      fn.call(*args_so_far)
    else
      ->(*more_args) { curry3(fn).call(*(args_so_far + more_args)) }
    end
  }
end

cur = curry3(sum3)
puts cur.call(1).call(2).call(3)
puts cur.call(1, 2).call(3)
puts cur.call(1).call(2, 3)
puts cur.call(1, 2, 3)
begin
  cur.call(1,2,3,4)
rescue => e
  puts e.message
end

f = ->(a,b,c) { "#{a}-#{b}-#{c}" }
cF = curry3(f)
puts cF.call('A').call('B','C')
