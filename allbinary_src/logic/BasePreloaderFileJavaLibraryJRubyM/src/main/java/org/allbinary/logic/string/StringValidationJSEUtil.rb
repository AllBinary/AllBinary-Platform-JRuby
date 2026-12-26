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
# package org.allbinary.logic.string

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module StringPackage

class StringValidationJSEUtil
    

    def initialize()
    end
    

    def self.isBlank(string)
        len = string.length
        i = 0
        while i < len
            c = string[i]
            if (c).match?(/\s/) == false
                return false
            end
            i += 1
        end
        return true
    end
end

end; end; end; end

