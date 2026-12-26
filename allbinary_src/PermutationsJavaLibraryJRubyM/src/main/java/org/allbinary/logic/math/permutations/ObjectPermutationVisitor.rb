# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.logic.math.permutations

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/visitor/Visitor"

module ::Org; module Allbinary; module Logic; module MathPackage; module Permutations

class ObjectPermutationVisitor < ::Org::Allbinary::Logic::Util::Visitor::Visitor
    attr_accessor :data, :stringBuilder

    def jfields_org_allbinary_logic_math_permutations_ObjectPermutationVisitor
        @data = nil unless instance_variable_defined?(:@data)
        @stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
    end
    

    def initialize(data)
        super()
        jfields_org_allbinary_logic_math_permutations_ObjectPermutationVisitor
        @data = data
    end
    

    def visit(anyType)
        @stringBuilder.delete(0, @stringBuilder.length())
        self.print(@data, @stringBuilder)
        return ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
    end
    java_overload :visit, 1, -> { [nil] } do |java_overload_args| true end
    

    def print_j1(data)
        stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        self.print(data, stringBuilder)
    end
    

    def print_j2(data, stringBuilder)
        tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        size = data.length
        i = 0
        while i < size
            stringBuilder.appendint(((tsUtil.hashCode(data[i])).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
            stringBuilder.append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().SPACE)
            i += 1
        end
        puts((stringBuilder.to_s).java_text)
    end
    java_overload_classes(:print_j2) { [nil, ::Org::Allbinary::Logic::StringPackage::StringMaker] }

    def print(*java_overload_args)
        return print_j1(*java_overload_args) if java_overload_args.length == 1
        return print_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method print takes #{java_overload_args.length} arguments"
    end
end

module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
require "java/lang/System"

end; end; end; end; end

