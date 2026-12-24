# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.logic.string

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsConstructor"

module ::Org; module Allbinary; module Logic; module StringPackage

class StringMaker
    attr_accessor :charArray, :currentLength

    def jfields_org_allbinary_logic_string_StringMaker
        @charArray = nil unless instance_variable_defined?(:@charArray)
        @currentLength = 0 unless instance_variable_defined?(:@currentLength)
    end
    

    def initialize()
        jfields_org_allbinary_logic_string_StringMaker
        @charArray = (Array.new(20, "\0")).tap { |java_array| java_array.instance_variable_set(:@java_component, :C) }
    end
    

    def append(string)
        string = "null" if string.nil?
        stringLength = string.length
        self.ensureCapacity(((((@currentLength + stringLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @charArray[@currentLength, (stringLength) - (0)] = string[0...stringLength].chars
        @currentLength = ((((@currentLength + stringLength) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return self
    end
    

    def appendchar(c)
        self.ensureCapacity(((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = c
        return self
    end
    

    def appendCharArray(charArray, start, end_)
        self.ensureCapacity(((((@currentLength + (end_ - start)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        index = start
        while index < end_
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = charArray[index]
            index += 1
        end
        return self
    end
    

    def appendbyte(b)
        self.append((b).to_s)
        return self
    end
    

    def appendshort(b)
        self.append((b).to_s)
        return self
    end
    

    def appendint(i)
        self.append((i).to_s)
        return self
    end
    

    def appendlong(l)
        self.append((l).to_s)
        return self
    end
    

    def appendfloat(f)
        self.append((f).java_float_text)
        return self
    end
    

    def appendboolean(bool)
        if bool
            self.ensureCapacity(((((@currentLength + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "t"
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "r"
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "u"
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "e"
        else
            self.ensureCapacity(((((@currentLength + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "f"
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "a"
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "l"
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "s"
            @charArray[(jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)] = "e"
        end
        return self
    end
    

    def ensureCapacity(minSize)
        oldCapacity = @charArray.length
        if minSize > oldCapacity
            newCapacity = ((((oldCapacity * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if newCapacity < minSize
                newCapacity = minSize
            end
            copy = (Array.new(newCapacity, "\0")).tap { |java_array| java_array.instance_variable_set(:@java_component, :C) }
            min = self.min(@charArray.length, newCapacity)
            ::JavaRuntime::Lang::System.arraycopy(@charArray, 0, copy, 0, min)
            @charArray = copy
        end
    end
    

    def min(value, value2)
        return ((value <= value2) ? value : value2)
    end
    

    def delete(start, end_)
        @currentLength = ((((@currentLength - (end_ - start)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return self
    end
    

    def length()
        return @currentLength
    end
    

    def toString()
        return @charArray[0, @currentLength].join
    end
    alias_method :to_s, :toString
end

require "java/lang/System"

end; end; end; end

