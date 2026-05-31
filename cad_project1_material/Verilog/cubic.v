/*
 * Copyright 2012, Homer Hsing <homer.hsing@gmail.com>
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

/* v0(a)+v1(a)+v2(a) == a^3 in GF(3^m) */

/* c == v0(a) */
module v0(a, c);
    input [39:0] a;
    output [39:0] c;
    assign c[1:0] = a[1:0];
    assign c[3:2] = a[26:25];
    assign c[5:4] = a[13:12];
    assign c[7:6] = a[3:2];
    assign c[9:8] = a[27:26];
    assign c[11:10] = a[15:14];
    assign c[13:12] = a[5:4];
    assign c[15:14] = a[29:28];
    assign c[17:16] = a[17:16];
    assign c[19:18] = a[39:38];
    assign c[21:20] = {a[22], a[23]};
    assign c[23:22] = a[19:17];
    assign c[25:24] = {a[30], a[29]};
    assign c[27:26] = a[26:25];
    assign c[29:28] = {a[12], a[13]};
    assign c[31:30] = {a[34], a[35]};
    assign c[33:32] = a[27:26];
    assign c[35:34] = {a[14], a[15]};
    assign c[37:36] = {a[36], a[37]};
    assign c[39:38] = a[20:19];
    
endmodule
/* c == v1(a) */
module v1(a, c);
    input [39:0] a;
    output [39:0] c;
    assign c[1:0] = a[29:28];
    assign c[3:2] = {a[16], a[15]};
    assign c[5:4] = 0;
    assign c[7:6] = a[35:34];
    assign c[9:8] = {a[18], a[17]};
    assign c[11:10] = 0;
    assign c[13:12] = a[37:36];
    assign c[15:14] = {a[19], a[20]};
    assign c[17:16] = 0;
    assign c[19:18] = a[7:6];
    assign c[21:20] = a[27:26];
    assign c[23:22] = 0;
    assign c[25:24] = a[9:8];
    assign c[27:26] = a[27:26];
    assign c[29:28] = a[16:15];
    assign c[31:30] = a[11:10];
    assign c[33:32] = a[20:19];
    assign c[35:34] = a[19:18];
    assign c[37:36] = a[13:12];
    assign c[39:38] = a[27:26];
    
endmodule
/* c == v2(a) */
module v2(a, c);
    input [39:0] a;
    output [39:0] c;
    assign c[1:0] = a[36:35];
    assign c[3:2] = 0;
    assign c[5:4] = 0;
    assign c[7:6] = a[38:37];
    assign c[9:8] = 0;
    assign c[11:10] = 0;
    assign c[13:12] = a[39:38];
    assign c[15:14] = 0;
    assign c[17:16] = 0;
    assign c[19:18] = a[30:29];
    assign c[21:20] = 0;
    assign c[23:22] = 0;
    assign c[25:24] = 0;
    assign c[27:26] = a[25:24];
    assign c[29:28] = 0;
    assign c[31:30] = 0;
    assign c[33:32] = a[27:26];
    assign c[35:34] = 0;
    assign c[37:36] = 0;
    assign c[39:38] = a[29:28];
    
endmodule
