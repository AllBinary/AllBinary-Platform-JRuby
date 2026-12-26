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
# package org.allbinary.logic.string.tokens

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module StringPackage; module Tokens

class Tokenizer
    attr_accessor :sep, :endSep

    def jfields_org_allbinary_logic_string_tokens_Tokenizer
        @sep = nil unless instance_variable_defined?(:@sep)
        @endSep = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
    end
    

    def initialize(sep)
        jfields_org_allbinary_logic_string_tokens_Tokenizer
        if ::Org::Allbinary::TsUtil.getInstance().compareTo(sep, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING) == 0
            raise StandardError.new("Sep provided is not valid")
        end
        @sep = sep
    end
    

    def setSep(sep)
        @sep = sep
    end
    

    def setEndSep(endSep)
        @endSep = endSep
    end
    

    def getInsideSep(string)
        tokenList = ::Org::Allbinary::Util::BasicArrayListD.new()
        index = 0
        size = string.length
        while index < size
            index = string.indexOf(@sep, index)
            if index != -1
                end_ = string.indexOf(@endSep, ((((index + @sep.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if end_ != -1
                    tokenList.add(string[((((index + @sep.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((end_ - (@endSep.length - 1)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                    index = ((((end_ + @endSep.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                else
                end
            else
                break
            end
        end
        return tokenList
    end
    

    def getTokensFromString(string, tokenVector)
        index = 0
        end_ = 0
        while index < string.length
            end_ = string.indexOf(@sep, index)
            if end_ != -1
                tokenVector.add(string[index...end_])
                index = ((((end_ + @sep.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            else
                tokenVector.add(string[index...string.length])
                break
            end
        end
        return tokenVector
    end
    

    def getTokens(stringVector)
        tokenHashtable = ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable()
        string = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        end_ = 0
        size = stringVector.size()
        index = 0
        while index < size
            string = stringVector.objectArray[index]
            end_ = string.indexOf(@sep)
            if end_ >= 0
                tokenHashtable.put(string[0...end_], string[((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...string.length])
            end
            index += 1
        end
        return tokenHashtable
    end
end

module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end

end; end; end; end; end

