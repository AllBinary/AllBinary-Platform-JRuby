# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.logic.string

require "java/lang/Object"
require "java/lang/JavaOverload"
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
        (java_aN66073 = @charArray; java_iN66073 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN66073[java_iN66073] = c)
        return self
    end
    

    def appendCharArray(charArray, start, end_)
        self.ensureCapacity(((((@currentLength + (end_ - start)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        index = start
        while index < end_
            (java_aN66263 = @charArray; java_iN66263 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN66263[java_iN66263] = charArray[index])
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
        f = f.to_f
        self.append((f).java_float_text)
        return self
    end
    

    def appendboolean(bool)
        if bool
            self.ensureCapacity(((((@currentLength + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            (java_aN67421 = @charArray; java_iN67421 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67421[java_iN67421] = "t")
            (java_aN67465 = @charArray; java_iN67465 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67465[java_iN67465] = "r")
            (java_aN67509 = @charArray; java_iN67509 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67509[java_iN67509] = "u")
            (java_aN67553 = @charArray; java_iN67553 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67553[java_iN67553] = "e")
        else
            self.ensureCapacity(((((@currentLength + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            (java_aN67156 = @charArray; java_iN67156 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67156[java_iN67156] = "f")
            (java_aN67200 = @charArray; java_iN67200 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67200[java_iN67200] = "a")
            (java_aN67244 = @charArray; java_iN67244 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67244[java_iN67244] = "l")
            (java_aN67288 = @charArray; java_iN67288 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67288[java_iN67288] = "s")
            (java_aN67332 = @charArray; java_iN67332 = (jp = @currentLength; @currentLength = ((((@currentLength + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67332[java_iN67332] = "e")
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

