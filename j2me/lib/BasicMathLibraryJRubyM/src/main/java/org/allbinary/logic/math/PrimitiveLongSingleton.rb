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
# package org.allbinary.logic.math

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module MathPackage

class PrimitiveLongSingleton
    attr_accessor :UNK, :NUMBER_ARRAY, :NUMBER_CHAR_ARRAY, :NUMBER_CHAR_ARRAYS, :ZERO

    def jfields_org_allbinary_logic_math_PrimitiveLongSingleton
        @UNK = ["U", "n", "k"]
        @NUMBER_ARRAY = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        @NUMBER_CHAR_ARRAY = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]
        @NUMBER_CHAR_ARRAYS = [["0"], ["1"], ["2"], ["3"], ["4"], ["5"], ["6"], ["7"], ["8"], ["9"]]
        @ZERO = [@NUMBER_CHAR_ARRAY[0]]
    end

    def initialize
        jfields_org_allbinary_logic_math_PrimitiveLongSingleton
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_PrimitiveLongSingleton_instance
    end
    

    # throws Exception
    def getNumberFromChar(numberAsChar)
        size = @NUMBER_CHAR_ARRAY.length
        index = 0
        while index < size
            if @NUMBER_CHAR_ARRAY[index] == numberAsChar
                return @NUMBER_ARRAY[index]
            end
            index += 1
        end
        raise StandardError.new(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append("numberAsChar was not in array: ").appendchar(numberAsChar).to_s)
    end

    def self.instance()
        PrimitiveLongSingleton.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_PrimitiveLongSingleton_instance) ? @@jfields_org_allbinary_logic_math_PrimitiveLongSingleton_instance : nil
    end

    def self.instance=(value)
        PrimitiveLongSingleton.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_PrimitiveLongSingleton_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_PrimitiveLongSingleton_instance = PrimitiveLongSingleton.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PrimitiveLongSingleton.java_static_fields
            return PrimitiveLongSingleton.const_get(name, false) if PrimitiveLongSingleton.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end

begin
    PrimitiveLongSingleton.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

