# 
# AllBinary Open License Version 1 
# Copyright (c) 2011 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.logic.math.permutations

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module MathPackage; module Permutations

class OrderedIntArrayPermutationUtil
    attr_accessor :TOTAL_ITERATIONS_TABLE, :FINISHED

    def jfields_org_allbinary_logic_math_permutations_OrderedIntArrayPermutationUtil
        @TOTAL_ITERATIONS_TABLE = "Total Iterations: "
        @FINISHED = "\nFINISHED"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_permutations_OrderedIntArrayPermutationUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_math_permutations_OrderedIntArrayPermutationUtil
    end
    

    def getNext(data)
        length = data.length
        i = ((((length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while data[i - 1] >= data[i]
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        j = length
        while data[j - 1] <= data[i - 1]
            j = ((((j - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        self.swap(data, ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((j - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        j = length
        while i < j
            self.swap(data, ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((j - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            j = ((((j - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def swap(data, a, b)
        temp = data[a]
        data[a] = data[b]
        data[b] = temp
    end
    

    def factorial(dataLength)
        temp = 1
        if dataLength > 1
            i = 1
            while i <= dataLength
                temp = ((jw = (temp * i)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
                i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return temp
    end
    

    def generate(data, visitor)
        iterations = self.factorial(data.length)
        print((@TOTAL_ITERATIONS_TABLE).java_text)
        puts((iterations).to_s)
        count = 0
        while count < ((jw = (iterations - 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
            self.getNext(data)
            visitor.visit(self)
            count += 1
        end
        puts((@FINISHED).java_text)
    end
    

    def self.main(args)
        _TOTAL = 3
        data = (Array.new(_TOTAL, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        i = 0
        while i < _TOTAL
            data[i] = i
            i += 1
        end
        permutationVisitor = IntPermutationVisitor.new(data)
        _ORIGINAL_DATA_LABEL = "Original Data: "
        print((_ORIGINAL_DATA_LABEL).java_text)
        permutationVisitor.print(data, ::Org::Allbinary::Logic::StringPackage::StringMaker.new())
        OrderedIntArrayPermutationUtil.getInstance().generate(data, permutationVisitor)
    end

    def self.instance()
        OrderedIntArrayPermutationUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_permutations_OrderedIntArrayPermutationUtil_instance) ? @@jfields_org_allbinary_logic_math_permutations_OrderedIntArrayPermutationUtil_instance : nil
    end

    def self.instance=(value)
        OrderedIntArrayPermutationUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_permutations_OrderedIntArrayPermutationUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_permutations_OrderedIntArrayPermutationUtil_instance = OrderedIntArrayPermutationUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OrderedIntArrayPermutationUtil.java_static_fields
            return OrderedIntArrayPermutationUtil.const_get(name, false) if OrderedIntArrayPermutationUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Util; module Visitor; autoload :Visitor, "org/allbinary/logic/util/visitor/Visitor" unless const_defined?(:Visitor, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
autoload :IntPermutationVisitor, "org/allbinary/logic/math/permutations/IntPermutationVisitor" unless const_defined?(:IntPermutationVisitor, false)
require "java/lang/System"

begin
    OrderedIntArrayPermutationUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

