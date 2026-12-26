# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/lang/JavaString"

module ::Org; module Allbinary; module Animation

class PathParser
    

    def self.tokenize(d)
        tokens = ::Org::Allbinary::Util::BasicArrayListD.new()
        sb = ::JavaRuntime::Lang::StringBuilder.new()
        i = 0
        while i < d.length
            c = d[i]
            if c == " " || c == "," || c == "\t" || c == "\n" || c == "\r"
                if sb.length() > 0
                    tokens.add(sb.to_s)
                    sb.setLength(0)
                end
            elsif c == "M" || c == "m" || c == "L" || c == "l" || c == "V" || c == "v" || c == "C" || c == "c" || c == "Z" || c == "z"
                if sb.length() > 0
                    tokens.add(sb.to_s)
                    sb.setLength(0)
                end
                tokens.add((c).java_text)
            else
                sb.append(c)
            end
            i += 1
        end
        if sb.length() > 0
            tokens.add(sb.to_s)
        end
        res = Array.new(tokens.size(), nil)
        tokens.toArrayType(res)
        return res
    end
    

    def self.parsePath(d, outX, outY, maxPoints)
        tokens = PathParser.tokenize(d)
        count = [0]
        fixedPoint = FixedPoint.getInstance()
        curX = 0
        curY = 0
        startX = 0
        startY = 0
        idx = 0
        while idx < tokens.length
            tok = tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]
            cmd = tok[0]
            if cmd == "M" || cmd == "m"
                x = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                y = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                if cmd == "m"
                    x = ((((x + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    y = ((((y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                curX = x
                curY = y
                startX = x
                startY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = ((((count[0] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            elsif cmd == "L" || cmd == "l"
                x = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                y = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                if cmd == "l"
                    x = ((((x + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    y = ((((y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                curX = x
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = ((((count[0] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            elsif cmd == "V" || cmd == "v"
                y = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                if cmd == "v"
                    y = ((((y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = ((((count[0] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            elsif cmd == "C" || cmd == "c"
                x1 = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                y1 = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                x2 = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                y2 = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                x3 = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                y3 = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                if cmd == "c"
                    x1 = ((((x1 + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    y1 = ((((y1 + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    x2 = ((((x2 + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    y2 = ((((y2 + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    x3 = ((((x3 + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    y3 = ((((y3 + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                PGUtil.getInstance().flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
                curX = x3
                curY = y3
            elsif cmd == "Z" || cmd == "z"
                curX = startX
                curY = startY
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = ((((count[0] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            while idx < tokens.length && !(PathParser.isCommand(tokens[idx]))
                if cmd == "M" || cmd == "m" || cmd == "L" || cmd == "l"
                    x = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                    y = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                    if cmd == "m" || cmd == "l"
                        x = ((((x + curX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        y = ((((y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    curX = x
                    curY = y
                    outX[count[0]] = curX
                    outY[count[0]] = curY
                    count[0] = ((((count[0] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                elsif cmd == "V" || cmd == "v"
                    y = fixedPoint.toFixed(JavaSemanticsText.parse_float(tokens[(jp = idx; idx = ((((idx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]))
                    if cmd == "v"
                        y = ((((y + curY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    curY = y
                    outX[count[0]] = curX
                    outY[count[0]] = curY
                    count[0] = ((((count[0] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        return count[0]
    end
    

    def self.isCommand(tok)
        c = tok[0]
        return "MmLlVvCcZz".indexOf(c) >= 0
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end
autoload :FixedPoint, "org/allbinary/animation/FixedPoint" unless const_defined?(:FixedPoint, false)
autoload :PGUtil, "org/allbinary/animation/PGUtil" unless const_defined?(:PGUtil, false)

end; end; end

