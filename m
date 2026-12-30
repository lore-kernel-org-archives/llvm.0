Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656649;
	b=f7fbtnNW23pnWnApEibth2cypwI5xmIjiE35BfI7CXNtqvJM9YvW/rBw73sXNgITQtMZ
	 ffBgzzwKvOerU8e5g1UpnzXYHT9JXRXRzeBojDVE54n0UMOBaWshof9Lj/oP2dfNjECpf
	 3VGxBQJy8oTwWG2XZLoEAOwHLAefGgkyLBtect8kH4RaVV0Rc1DEBK5xcU+pRMcVkRb20
	 AZYxV/cJBZvjO9Iw8BxiD1L+C9J6H9vONVmdVZ87hqPDubmr+Yd9XXu5Psz9+TmWLAAkF
	 sJFkxs3YvG9LdEhg37481+Oow0/NGNu8Vm/YIwNYrPqkd2l8aJ5lGQyL4jkyVs6K1wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GFO4RYfPCQLykQPhLByuaO3CzIkba7APoXK9n6Drmow=;
	b=yctJAcMdAXdf391d2WJbEHSKJJZsuai6zZ7z7onGfdwnTTaMl02LKji4HRaB/kIHhbwc
	 nMs+xP5ywzqTUNtlhzSwJbVqAjGWQnE+gtcU+cf7dVeHyGsZebcz1SP00gnlVerEyoIyy
	 nSUrgTTXpRzT2iluQL20I+J6b/4CRW8CDwvW3yEBPOxrTKZgzq/Usvxx4S35hV9mSYYIt
	 6NdcOG6uIXHLuLCkVChgbL4tpvHDc5ijdr6BHMmrKZ0mHo8PmnufU3NO6K29myIYI6Yix
	 gDQe6+2YxzwccncOHtYXTbkHQHRu7FcfHy2h86rfwqRzgNDakFGwt4qudK73QBJ6LUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpQHgJ7L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XlwkeOnm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA28606A684
	for <llvm@lists.linux.dev>; Wed, 30 Dec 2026 18:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA28606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpQHgJ7L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XlwkeOnm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQMYr2880376
	for <llvm@lists.linux.dev>; Wed, 30 Dec 2026 18:50:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=GFO4RYfPCQLykQPhLByuaO3CzIkba7APoXK
	9n6Drmow=; b=FpQHgJ7LP+Rim1B+7c+OHAl7Bk4hEAoyJbUdAdBgYGcziWYTme+
	5wBNR+FNlAuR2AxtJqNWdnbiDCLs/05ViXqRI41FeKo4QV/rUc58Y0z1JdV7ygta
	+Z3DRnNCuicv/n+2fmXNolY/5CF/8Qweigyj1NBhcumikMN/y8DRRrbdEYHWIsPe
	tnr6yryGksui0EHI/SBZzUWx6l1eanlWDbM1L3a0sRmdvKd89kocczbRw+JG5aIg
	Ha9BwjQukWJf/jf7AMIzS4UpPFwIaRFVCcTyOo6bC5vpvKn3nDTslvCCSB1c3zIP
	z9A79IUPlXYJwar4uqjn3YO2kof6ej4BlXg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3re2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Wed, 30 Dec 2026 18:50:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso1189278585a.1
        for <llvm@lists.linux.dev>; Wed, 30 Dec 2026 10:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798656647; x=1799261447; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GFO4RYfPCQLykQPhLByuaO3CzIkba7APoXK9n6Drmow=;
        b=XlwkeOnmBJmih3FRolCwB8AlGfLsJlkXeI4kkG0C5+8nSqHmrNVEzFQF4Y4CfhsLOe
         WuzrKBNEr+pzHj3m0+sS373rqCMxcXGLEgV0kQAbxXWiOE6EvOSbpvsjpAX4OTzw2HFM
         wiM0FkQEo5Zc9QkSms4hUxMfbLWhxaiT5zxqvvKbM2AdxGU12KELB0RnO1N0i6XA6Y2G
         EO6bmhaSzQc2tlVUCMP8ePB6JrL94QYuP3cVOZlHLk8BmFY8DYpKFHGZZGWWIzTNC2vi
         w23bHW67rIILeyJqEGSvYK6GJNlir5A2p6GMQ2AmOo8QzoSNh2365RE7X8NvOYGPIHPZ
         4THg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656647; x=1799261447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GFO4RYfPCQLykQPhLByuaO3CzIkba7APoXK9n6Drmow=;
        b=T6YplNK/5fQxhU2T+NEcnADhMok+g3MUALA7/5yMgZphPX+99kVB6xOTlbKD9iWicd
         ZF3OtCfnIgsj0NWslvx4xPs2co7d6Gz5L/kNX1eeFw/nsH4xyesAL8iQWOAKirgxUloc
         5IaglDvfEVk/PJ11BKHQr2q/pkeYxCoYi4/mywwHBRZyGptuJH3PTJToa4AcAimNQJt4
         LlqNRzwuXwhkwn/Fxm6Gs+QsylSwZaXV3mozxPdD5fwORgilzcgGncLYbSSYKl0w2E5l
         OmI+LOgI6nzUGXCF34vbph8QHepPijVYtxBREqSmNdS3XHHCN3F9B6CHsSdEGfZQPzNC
         ElCg==
X-Forwarded-Encrypted: i=1; AL+hErHQGfj3MsxCDIynq8cXHtR+VQRiC78LG/xXkgpWWCxRUyHnQ3xs+lZBrdaQTvjlINxPEyRN@lists.linux.dev
X-Gm-Message-State: AB4q+uGn16Ku/i6QOksYfFrtmG7UE6WHw7epjEgeuvepEgq/NHlM/yBP
	M+ki7gj1hubZIXjs/G15A5iUEDoMYOZ083imWeOj+3Gzr6kN1fusGmtEBtgtLGigB8cr1b9EASA
	a2dc7VdZWd9QIPkaKjV6j+WA2VY/FBAfCERADGq8zVHUKIFmiuX9L7bxF
X-Gm-Gg: AZFdTZct+8HmYZ1Gu+dhqejnw65gYrI0yIXBrBxNAjZV7wunWJKAVbTyISVv46OmC+V
	de3nh6EuWhDxrdtihqj3CoRsoWG0Ohd76WBDifuU69ZzpRpqvx9yTGcYide01ll9RB5AFn9DRM2
	b5D1E1TrbKbO+QAkjFDZz4eMcwwUizkwEv73wGf+FLeiRcwDMHFlZQX4V/m0A5IejLLQJk7lGON
	4gJMABWWH1trdeNPCcGK33nZYDLOe0Ht0f2LMfl6AOT6cRQXrkJx/N3hKJVW9Tpsccad9v3Q8RF
	6/k+2hkGGHGsav+dgB3j8TlvA0wP7eAvsaXOKeKm914mphwRJHAA6vZfSHsgujkxjoVVIA4xQfM
	1ufbi/sNxX7KD/RuSfQ8rLsHCFdpFR9V2XCZx9flNaDOPxrx/Qh1c0P4vTRc1jrwoI7hWqi0m
X-Received: by 2002:a05:620a:7085:b0:954:f5d8:85e6 with SMTP id af79cd13be357-955a2067688mr5076102085a.22.1798656646599;
        Wed, 30 Dec 2026 10:50:46 -0800 (PST)
X-Received: by 2002:a05:620a:7085:b0:954:f5d8:85e6 with SMTP id af79cd13be357-955a2067688mr5076098185a.22.1798656646045;
        Wed, 30 Dec 2026 10:50:46 -0800 (PST)
Received: from quoll ([178.197.218.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm490815545e9.9.2026.12.30.10.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:50:45 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: Matthias Kaehlcke <mka@chromium.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>, linux-usb@vger.kernel.org,
        llvm@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH] usb: misc: onboard_usb_dev: Avoid duplicated onboard_dev_match array
Date: Wed, 30 Dec 2026 19:50:33 +0100
Message-ID: <20261230185032.700903-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=18271; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=aQGmavVg46rEaLgQqRThVT+VOzzsxHZZnW70jEgrGY8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrNVJ47RWDb5dYOswWZef+WygA/3BR5HZURdoAz
 a8mrEsQlbGJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCazVSeAAKCRDBN2bmhouD
 12cwD/9830Y2jV64WIJGB6BohEpHp5alnFKrA8o4GFBt5bZstZoOrsP8YZLfRttoFZwcsBtVuYb
 8YXvx5m/re76HIWGVrjiA19poyv5eNHEjUAU9VUZ4bZhJhoq616PUWPn0+0BNdpT4oTHuxM2ekL
 OLRGdN9dY5r1gAt4K/VqdkpjXrTtXNaIrnGt1p4cx/IUUFMQueUOYXz2PdYf3Wbs5xap3EbF/f/
 Tyo3JOwZ2NSF2LdVdKNHAa46S6k9xubkQ60rzMy1SkiRi5gPOixB/MHzq1RcMqgqYF08HqjcHyD
 4E9BHtd3JQdPk9iA24OpVj01LI1Du26UCAzCvjVTGhDlkTaQMpb7VTLKdo0eklnYGg+j2adAMEe
 tCztOY9/kCUmKk3r8Zz7TSX4/Mb7++xq88lR6jGx3wP1wThDesH0WZ9RWXrPyieY6tc7WSkKxmx
 5sZ0gqcQENFz0Eb51o++EeyvZUbo1L6SteF0fsm5Q/F89wPPjhtdAiiPiURE+FRBMEXoXdLgeRg
 LBVa2eFpCdTssls3A4RfXteVz6/mbntpHyzopoC0/0CtV4RAfrM3Cfhk/bmOR4Qvw9SdHuzMPrQ
 Tnh9plVb+NLg/4zzMTu3G5HhyRZOxD0K/uK+VUMqu/7+Fqf4v+UrH4zO7zGwB7uvUzknr72In7e m5xVVHUnk4c3TEw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MiBTYWx0ZWRfXwTvFcH/1GmgZ
 huvqxaXhIyoGj/DXy3Nxx+ittT7wKanCu3EFXw6xmDfKDypHxVbp+q8DT8WPhxuCBlMfrFNf1kn
 T7ndhANw8ciBQ88Y1KFA8p8kwUpFPV4=
X-Proofpoint-ORIG-GUID: we1h9gm8mFzaMV3CTSccVeqctwn2kIfF
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b355287 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=uyPgTw0bjBTS2cVxpiNm5w==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=HWMxLbX66VCW0dIlUXoA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: we1h9gm8mFzaMV3CTSccVeqctwn2kIfF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MiBTYWx0ZWRfX2mG17IEh6HjD
 +npldQK8mC95oNVmSaSO2bWAPwmfcWxSfGfgvcvKbwnam6pfrCGueDPbDwQ2mLvQi7TQ1JXHLwy
 xqA4aE1qlPSPxTY6iPKZWSITAb2Hden9Q4kBUlpV129z8VIr/RUVeT8LS+MlJwAMkhtDf8/DA61
 OQUl1FmKYPBRc8rQO63FTbnyeFEkYb9mclftugkSvyY4UlT95qAAIHHsgsGE5tLsu7P6u2xnlBR
 dTs34WjnGMCAl881yeNGufvEfd6F1sLrd+Nz7Qn3bp4I2uYmja2cXwxpVJpY0lzNPntQtLdCMOS
 REgn5Tn6z8gBfZl9XMlw6LGATMOQeRadzkazq9WPYkfwO/h0xpmwPsXBUJWHyqfJ6mnH5sEYZxG
 4fyRpDw0axfSx3+J5w/BK8aPAD+j+jW+8mJABdEq2eSZhKahUF4x/1CPwcP6NMk0SWcnOv++5Av
 m+AvxKTXIqV9HEGNQpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300072

The array 'onboard_dev_match' of 'struct of_device_id' is defined in a
header included by two different units: onboard_usb_dev.c and
onboard_usb_dev_pdevs.c, which means data is duplicated both on disk and
memory.  The onboard_usb_dev.c needs compatibles and their match data,
but onboard_usb_dev_pdevs.c uses only the compatibles, thus the match
data is wasted memory.

Avoid duplication of match data by:
1. Moving the match data ('struct onboard_dev_pdata') and
   'onboard_dev_match' array ('struct of_device_id') onboard_usb_dev.c.

2. Defining in the shared header a helper macro ONBOARD_DEV_LIST() which
   will construct the contents of 'of_device_id' array with all the
   compatibles.

3. Keeping only array of compatibles, so only strings, in the
   onboard_usb_dev_pdevs.c using that macro.

Usage of macro allows to keep the actual compatible only in one place
(the header), although it means that the header references match data
from the onboard_usb_dev.c.

Entire exercise reduce the sizes (built with LLVM, arm64):
 - onboard_usb_dev.o: no change
 - onboard_usb_dev_pdevs.o (which goes to usbcore): 24.5 -> 11.3 kB
   (where .rodata: 17101 -> 3168 bytes; .data 3008 -> 3712 bytes)

The replacement of_match_node()->of_device_compatible_match() in
onboard_usb_dev_pdevs.c is almost complementary: both iterate under
raw_spin_lock and the first calls __of_device_is_compatible() anyway.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

Both checkpatch warnings are expected:
1. "ERROR: Macros with complex values should be enclosed in parentheses"
   Macro should not be called in complex cases, because it is supposed
   to be part of array definition. do-while won't work, either.

2. "WARNING: Argument '_data' is not used in function-like macro"
   Argument must be provided because macro takes two, although only
   first driver uses it.
---
 drivers/usb/misc/onboard_usb_dev.c       | 171 ++++++++++++++
 drivers/usb/misc/onboard_usb_dev.h       | 272 +++++------------------
 drivers/usb/misc/onboard_usb_dev_pdevs.c |   9 +-
 3 files changed, 235 insertions(+), 217 deletions(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index c39b9c7de78d..1f92ff90a4ea 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -30,6 +30,170 @@
 
 #include "onboard_usb_dev.h"
 
+#define MAX_SUPPLIES 6
+
+struct onboard_dev_pdata {
+	unsigned long reset_us;		/* reset pulse width in us */
+	unsigned long power_on_delay_us; /* power on delay in us */
+	unsigned int num_supplies;	/* number of supplies */
+	const char * const supply_names[MAX_SUPPLIES];
+	bool is_hub;
+};
+
+static const struct onboard_dev_pdata microchip_usb424_data = {
+	.reset_us = 1,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata microchip_usb2514_data = {
+	.reset_us = 1,
+	.num_supplies = 2,
+	.supply_names = { "vdd", "vdda" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata microchip_usb4604_data = {
+	.reset_us = 3000,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata microchip_usb5744_data = {
+	.reset_us = 0,
+	.power_on_delay_us = 10000,
+	.num_supplies = 2,
+	.supply_names = { "vdd", "vdd2" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata parade_ps5511_data = {
+	.reset_us = 500,
+	.num_supplies = 2,
+	.supply_names = { "vddd11", "vdd33"},
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata realtek_rts5411_data = {
+	.reset_us = 0,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata realtek_rtl8188etv_data = {
+	.reset_us = 0,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = false,
+};
+
+static const struct onboard_dev_pdata asix_ax88179_data = {
+	.reset_us = 1000,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = false,
+};
+
+static const struct onboard_dev_pdata prolific_pl2775_data = {
+	.reset_us = 1000,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = false,
+};
+
+static const struct onboard_dev_pdata ti_tusb8020b_data = {
+	.reset_us = 3000,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata usbest_hidtouch_data = {
+	.reset_us = 1000,
+	.power_on_delay_us = 100000,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = false,
+};
+
+static const struct onboard_dev_pdata bison_intcamera_data = {
+	.reset_us = 1000,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = false,
+};
+
+static const struct onboard_dev_pdata corechips_sl6341_data = {
+	.reset_us = 10000,
+	.num_supplies = 2,
+	.supply_names = { "vdd1v1", "vdd3v3" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata cypress_hx3_data = {
+	.reset_us = 10000,
+	.num_supplies = 2,
+	.supply_names = { "vdd", "vdd2" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata genesys_gl850g_data = {
+	.reset_us = 3,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata genesys_gl852g_data = {
+	.reset_us = 50,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata genesys_gl3590_data = {
+	.reset_us = 50,
+	.num_supplies = 2,
+	.supply_names = { "vdd", "vdd12" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata usb_a_conn_data = {
+	.num_supplies = 1,
+	.supply_names = { "vbus" },
+};
+
+static const struct onboard_dev_pdata vialab_vl817_data = {
+	.reset_us = 10,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata wch_ch334_data = {
+	.reset_us = 14000,
+	.num_supplies = 2,
+	.supply_names = { "vdd33", "v5" },
+	.is_hub = true,
+};
+
+static const struct onboard_dev_pdata xmos_xvf3500_data = {
+	.reset_us = 1,
+	.num_supplies = 2,
+	.supply_names = { "vdd", "vddio" },
+	.is_hub = false,
+};
+
+static const struct onboard_dev_pdata rockchip_rk1808_data = {
+	.reset_us = 25000,
+	.num_supplies = 6,
+	.supply_names = { "vdd", "vddlog", "vddcpu", "vdd0v8", "vcc1v8", "vccio" },
+	.is_hub = false,
+};
+
 /* USB5744 register offset and mask */
 #define USB5744_CMD_ATTACH			0xAA
 #define USB5744_CMD_ATTACH_LSB			0x56
@@ -557,6 +721,13 @@ static void onboard_dev_remove(struct platform_device *pdev)
 	onboard_dev_power_off(onboard_dev);
 }
 
+#define ONBOARD_DEV_OF_MATCH(_compat, _data)	\
+	{ .compatible = _compat, .data = &_data, },
+
+static const struct of_device_id onboard_dev_match[] = {
+	ONBOARD_DEV_LIST(ONBOARD_DEV_OF_MATCH)
+	{}
+};
 MODULE_DEVICE_TABLE(of, onboard_dev_match);
 
 static const struct dev_pm_ops __maybe_unused onboard_dev_pm_ops = {
diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index ab99bf28649e..797213fa1ab0 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -6,221 +6,61 @@
 #ifndef _USB_MISC_ONBOARD_USB_DEV_H
 #define _USB_MISC_ONBOARD_USB_DEV_H
 
-#define MAX_SUPPLIES 6
-
-struct onboard_dev_pdata {
-	unsigned long reset_us;		/* reset pulse width in us */
-	unsigned long power_on_delay_us; /* power on delay in us */
-	unsigned int num_supplies;	/* number of supplies */
-	const char * const supply_names[MAX_SUPPLIES];
-	bool is_hub;
-};
-
-static const struct onboard_dev_pdata microchip_usb424_data = {
-	.reset_us = 1,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata microchip_usb2514_data = {
-	.reset_us = 1,
-	.num_supplies = 2,
-	.supply_names = { "vdd", "vdda" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata microchip_usb4604_data = {
-	.reset_us = 3000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata microchip_usb5744_data = {
-	.reset_us = 0,
-	.power_on_delay_us = 10000,
-	.num_supplies = 2,
-	.supply_names = { "vdd", "vdd2" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata parade_ps5511_data = {
-	.reset_us = 500,
-	.num_supplies = 2,
-	.supply_names = { "vddd11", "vdd33"},
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata realtek_rts5411_data = {
-	.reset_us = 0,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata realtek_rtl8188etv_data = {
-	.reset_us = 0,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = false,
-};
-
-static const struct onboard_dev_pdata asix_ax88179_data = {
-	.reset_us = 1000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = false,
-};
-
-static const struct onboard_dev_pdata prolific_pl2775_data = {
-	.reset_us = 1000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = false,
-};
-
-static const struct onboard_dev_pdata ti_tusb8020b_data = {
-	.reset_us = 3000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata usbest_hidtouch_data = {
-	.reset_us = 1000,
-	.power_on_delay_us = 100000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = false,
-};
-
-static const struct onboard_dev_pdata bison_intcamera_data = {
-	.reset_us = 1000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = false,
-};
-
-static const struct onboard_dev_pdata corechips_sl6341_data = {
-	.reset_us = 10000,
-	.num_supplies = 2,
-	.supply_names = { "vdd1v1", "vdd3v3" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata cypress_hx3_data = {
-	.reset_us = 10000,
-	.num_supplies = 2,
-	.supply_names = { "vdd", "vdd2" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata genesys_gl850g_data = {
-	.reset_us = 3,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata genesys_gl852g_data = {
-	.reset_us = 50,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata genesys_gl3590_data = {
-	.reset_us = 50,
-	.num_supplies = 2,
-	.supply_names = { "vdd", "vdd12" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata usb_a_conn_data = {
-	.num_supplies = 1,
-	.supply_names = { "vbus" },
-};
-
-static const struct onboard_dev_pdata vialab_vl817_data = {
-	.reset_us = 10,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata wch_ch334_data = {
-	.reset_us = 14000,
-	.num_supplies = 2,
-	.supply_names = { "vdd33", "v5" },
-	.is_hub = true,
-};
-
-static const struct onboard_dev_pdata xmos_xvf3500_data = {
-	.reset_us = 1,
-	.num_supplies = 2,
-	.supply_names = { "vdd", "vddio" },
-	.is_hub = false,
-};
-
-static const struct onboard_dev_pdata rockchip_rk1808_data = {
-	.reset_us = 25000,
-	.num_supplies = 6,
-	.supply_names = { "vdd", "vddlog", "vddcpu", "vdd0v8", "vcc1v8", "vccio" },
-	.is_hub = false,
-};
-
-static const struct of_device_id onboard_dev_match[] = {
-	{ .compatible = "usb-a-connector", .data = &usb_a_conn_data, },
-	{ .compatible = "usb424,2412", .data = &microchip_usb424_data, },
-	{ .compatible = "usb424,2422", .data = &microchip_usb424_data, },
-	{ .compatible = "usb424,2514", .data = &microchip_usb2514_data, },
-	{ .compatible = "usb424,2517", .data = &microchip_usb424_data, },
-	{ .compatible = "usb424,2744", .data = &microchip_usb5744_data, },
-	{ .compatible = "usb424,4604", .data = &microchip_usb4604_data, },
-	{ .compatible = "usb424,5744", .data = &microchip_usb5744_data, },
-	{ .compatible = "usb451,8025", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8027", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8040", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8041", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8042", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8043", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8140", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8142", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8440", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb451,8442", .data = &ti_tusb8020b_data, },
-	{ .compatible = "usb457,817", .data = &usbest_hidtouch_data, },
-	{ .compatible = "usb4b4,6504", .data = &cypress_hx3_data, },
-	{ .compatible = "usb4b4,6506", .data = &cypress_hx3_data, },
-	{ .compatible = "usb4b4,6570", .data = &microchip_usb424_data, },
-	{ .compatible = "usb4f2,b354", .data = &bison_intcamera_data, },
-	{ .compatible = "usb5e3,608", .data = &genesys_gl850g_data, },
-	{ .compatible = "usb5e3,610", .data = &genesys_gl852g_data, },
-	{ .compatible = "usb5e3,620", .data = &genesys_gl852g_data, },
-	{ .compatible = "usb5e3,625", .data = &genesys_gl3590_data, },
-	{ .compatible = "usb5e3,626", .data = &genesys_gl852g_data, },
-	{ .compatible = "usb5e3,629", .data = &genesys_gl852g_data, },
-	{ .compatible = "usb5e3,630", .data = &genesys_gl852g_data, },
-	{ .compatible = "usb67b,2775", .data = &prolific_pl2775_data, },
-	{ .compatible = "usbb95,1790", .data = &asix_ax88179_data, },
-	{ .compatible = "usbbda,179", .data = &realtek_rtl8188etv_data, },
-	{ .compatible = "usbbda,411", .data = &realtek_rts5411_data, },
-	{ .compatible = "usbbda,5411", .data = &realtek_rts5411_data, },
-	{ .compatible = "usbbda,414", .data = &realtek_rts5411_data, },
-	{ .compatible = "usbbda,5414", .data = &realtek_rts5411_data, },
-	{ .compatible = "usb1a40,0101", .data = &vialab_vl817_data, },
-	{ .compatible = "usb1a86,8091", .data = &wch_ch334_data, },
-	{ .compatible = "usb1da0,5511", .data = &parade_ps5511_data, },
-	{ .compatible = "usb1da0,55a1", .data = &parade_ps5511_data, },
-	{ .compatible = "usb2109,817", .data = &vialab_vl817_data, },
-	{ .compatible = "usb2109,2817", .data = &vialab_vl817_data, },
-	{ .compatible = "usb20b1,0013", .data = &xmos_xvf3500_data, },
-	{ .compatible = "usb2207,1808", .data = &rockchip_rk1808_data, },
-	{ .compatible = "usb2207,180a", .data = &rockchip_rk1808_data, },
-	{ .compatible = "usb3431,6241", .data = &corechips_sl6341_data, },
-	{ .compatible = "usb3431,6341", .data = &corechips_sl6341_data, },
-	{ .compatible = "usb5986,1198", .data = &bison_intcamera_data, },
-	{}
-};
+/*
+ * List of supported onboard USB devices: compatible and its
+ * struct onboard_dev_pdata. The driver uses both, while the platform device
+ * creation code in USB core needs only the compatibles, so let each user
+ * expand the list as needed instead of duplicating all the data.
+ */
+#define ONBOARD_DEV_LIST(entry)						\
+	entry("usb-a-connector", usb_a_conn_data)			\
+	entry("usb424,2412", microchip_usb424_data)			\
+	entry("usb424,2422", microchip_usb424_data)			\
+	entry("usb424,2514", microchip_usb2514_data)			\
+	entry("usb424,2517", microchip_usb424_data)			\
+	entry("usb424,2744", microchip_usb5744_data)			\
+	entry("usb424,4604", microchip_usb4604_data)			\
+	entry("usb424,5744", microchip_usb5744_data)			\
+	entry("usb451,8025", ti_tusb8020b_data)				\
+	entry("usb451,8027", ti_tusb8020b_data)				\
+	entry("usb451,8040", ti_tusb8020b_data)				\
+	entry("usb451,8041", ti_tusb8020b_data)				\
+	entry("usb451,8042", ti_tusb8020b_data)				\
+	entry("usb451,8043", ti_tusb8020b_data)				\
+	entry("usb451,8140", ti_tusb8020b_data)				\
+	entry("usb451,8142", ti_tusb8020b_data)				\
+	entry("usb451,8440", ti_tusb8020b_data)				\
+	entry("usb451,8442", ti_tusb8020b_data)				\
+	entry("usb457,817", usbest_hidtouch_data)			\
+	entry("usb4b4,6504", cypress_hx3_data)				\
+	entry("usb4b4,6506", cypress_hx3_data)				\
+	entry("usb4b4,6570", microchip_usb424_data)			\
+	entry("usb4f2,b354", bison_intcamera_data)			\
+	entry("usb5e3,608", genesys_gl850g_data)			\
+	entry("usb5e3,610", genesys_gl852g_data)			\
+	entry("usb5e3,620", genesys_gl852g_data)			\
+	entry("usb5e3,625", genesys_gl3590_data)			\
+	entry("usb5e3,626", genesys_gl852g_data)			\
+	entry("usb5e3,629", genesys_gl852g_data)			\
+	entry("usb5e3,630", genesys_gl852g_data)			\
+	entry("usb67b,2775", prolific_pl2775_data)			\
+	entry("usbb95,1790", asix_ax88179_data)				\
+	entry("usbbda,179", realtek_rtl8188etv_data)			\
+	entry("usbbda,411", realtek_rts5411_data)			\
+	entry("usbbda,5411", realtek_rts5411_data)			\
+	entry("usbbda,414", realtek_rts5411_data)			\
+	entry("usbbda,5414", realtek_rts5411_data)			\
+	entry("usb1a40,0101", vialab_vl817_data)			\
+	entry("usb1a86,8091", wch_ch334_data)				\
+	entry("usb1da0,5511", parade_ps5511_data)			\
+	entry("usb1da0,55a1", parade_ps5511_data)			\
+	entry("usb2109,817", vialab_vl817_data)				\
+	entry("usb2109,2817", vialab_vl817_data)			\
+	entry("usb20b1,0013", xmos_xvf3500_data)			\
+	entry("usb2207,1808", rockchip_rk1808_data)			\
+	entry("usb2207,180a", rockchip_rk1808_data)			\
+	entry("usb3431,6241", corechips_sl6341_data)			\
+	entry("usb3431,6341", corechips_sl6341_data)			\
+	entry("usb5986,1198", bison_intcamera_data)
 
 #endif /* _USB_MISC_ONBOARD_USB_DEV_H */
diff --git a/drivers/usb/misc/onboard_usb_dev_pdevs.c b/drivers/usb/misc/onboard_usb_dev_pdevs.c
index cdb6949e18ec..543528a11bdb 100644
--- a/drivers/usb/misc/onboard_usb_dev_pdevs.c
+++ b/drivers/usb/misc/onboard_usb_dev_pdevs.c
@@ -24,9 +24,16 @@ struct pdev_list_entry {
 	struct list_head node;
 };
 
+#define ONBOARD_DEV_COMPATIBLE(_compat, _data)	_compat,
+
+static const char * const onboard_dev_compatibles[] = {
+	ONBOARD_DEV_LIST(ONBOARD_DEV_COMPATIBLE)
+	NULL
+};
+
 static bool of_is_onboard_usb_dev(struct device_node *np)
 {
-	return !!of_match_node(onboard_dev_match, np);
+	return of_device_compatible_match(np, onboard_dev_compatibles);
 }
 
 /**
-- 
2.53.0

