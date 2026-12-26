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
# require "java/util/Arrays"

module ::Org; module Allbinary; module Logic; module MathPackage; module Permutations

class OrderedObjectArrayPermutationUtil
    attr_accessor :TOTAL_ITERATIONS_TABLE, :FINISHED

    def jfields_org_allbinary_logic_math_permutations_OrderedObjectArrayPermutationUtil
        @TOTAL_ITERATIONS_TABLE = "Total Iterations: "
        @FINISHED = "\nFINISHED"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_permutations_OrderedObjectArrayPermutationUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_math_permutations_OrderedObjectArrayPermutationUtil
    end
    

    def getNext(data)
        length = data.length
        i = ((((length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        while tsUtil.hashCode(data[i - 1]) >= tsUtil.hashCode(data[i])
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        j = length
        while tsUtil.hashCode(data[j - 1]) <= tsUtil.hashCode(data[i - 1])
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
        _TOTAL = 7
        data = Array.new(_TOTAL, nil)
        i = 0
        while i < _TOTAL
            data[i] = ComparableObject.new()
            i += 1
        end
        Arrays.sort(data)
        permutationVisitor = ObjectPermutationVisitor.new(data)
        _ORIGINAL_DATA_LABEL = "Original Data: "
        print((_ORIGINAL_DATA_LABEL).java_text)
        permutationVisitor.visit(data)
        OrderedObjectArrayPermutationUtil.getInstance().generate(data, permutationVisitor)
    end

    def self.instance()
        OrderedObjectArrayPermutationUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_permutations_OrderedObjectArrayPermutationUtil_instance) ? @@jfields_org_allbinary_logic_math_permutations_OrderedObjectArrayPermutationUtil_instance : nil
    end

    def self.instance=(value)
        OrderedObjectArrayPermutationUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_permutations_OrderedObjectArrayPermutationUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_permutations_OrderedObjectArrayPermutationUtil_instance = OrderedObjectArrayPermutationUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OrderedObjectArrayPermutationUtil.java_static_fields
            return OrderedObjectArrayPermutationUtil.const_get(name, false) if OrderedObjectArrayPermutationUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; module Util; module Visitor; autoload :Visitor, "org/allbinary/logic/util/visitor/Visitor" unless const_defined?(:Visitor, false); end; end; end; end; end
autoload :ComparableObject, "org/allbinary/logic/math/permutations/ComparableObject" unless const_defined?(:ComparableObject, false)
autoload :ObjectPermutationVisitor, "org/allbinary/logic/math/permutations/ObjectPermutationVisitor" unless const_defined?(:ObjectPermutationVisitor, false)
require "java/lang/System"

begin
    OrderedObjectArrayPermutationUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

