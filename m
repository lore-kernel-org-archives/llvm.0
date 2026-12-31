Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707208;
	b=FGnnTrYVvpASl47y7Ujrudoc03M+RBUnyMiJqxsbQOMMaKbQndK1tKwZixix9ZbRWRGK
	 BRoQ/tSm+asODT0wJCNrW5U99SW0ODI0I7ml6b2kfN8DEBYIsJPdALMTrXss86J6zih/Q
	 X98tiO16u+CmOjtbFblZjCSeR4iDbicaWQQjirb91vyXMy63Lx4nclBdUc54HZh5jAgsR
	 AatbwXruEoLjinslLUkqj89inNHM9kQEZH0UVG0LYJb64TBCNfvBqFhhdqmJNfA6mGabz
	 nsVb7ClMbh8keqCC/nYzPytt7xVJroALKkmtrobKoTpe5v7HoVgOL6/sylrdepNLpUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bmRBIgJtzGclL6MvnOz3jBHkVOXRmy0iQ93iTlMZOqA=;
	b=0x19GstYhYnF0EPVAXJR0vCbDNMv8GOIefRH5vS5zHHpxRPJ4BsarSAEi6V2U8kmDsMb
	 dAQNNvSiN+CtKN4CamWvoJJV7/SUWQgZvfA3JXOryd2UiPwHHnVvJBUo+IyCClnpDzSuw
	 9xfqllcAZoHVhiWO8N8VgTQKQQZD0HpE/fStmZ4vKeZCImRaO+MyTlApZb17BjU/yAxM7
	 qjfrDRHcTHo2sD2G0gEUqVdj4Z8lqkOR/upjQhFTFuBlkpBYY0NJyj54Uh7eosNzftXTp
	 HFttcvJnPm0WR2Uyp5Jbw7BUNGg1pvTE4UnhZjUysK2ZTCmbWM0tXBxm8pE40sCecMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UHonJ2Al;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aa2fvYLi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3A8606A683
	for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 08:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3A8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UHonJ2Al;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aa2fvYLi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5u26K1295275
	for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 08:53:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bmRBIgJtzGclL6MvnOz3jBHkVOXRmy0iQ93
	iTlMZOqA=; b=UHonJ2AlcKIem8VUbzb5mw+6BMOxBlr8bvxL7MmmsaFphDxt2jE
	wds+5AYAa6CmH6rmv+fe9UlrXzHdWxbSLj6Fyt/59RrsFuy8J8F4x88O5uLTn6Lz
	05m1KQ7NbcvFzyowt+X/pcuU5D2wFPlYZE2Yj9i+ry2Jk0cHX/MzcVD3Q3Zh6mVR
	i4e459JRIBJdNthzqImCX7bJZx64q9KmxdmLbqPJ7dw/SrqJ1kas0NI3Ucb7cund
	fEu6Z7XqgBrItXxoTq2seGZL4wJtr1/P64wRmQbUcaxgPbxc2jTMjIxGjCyPB/Oe
	KPYV+9nC4YF1cH7pF4m87sZ6cTycaX/vZeg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh16f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 08:53:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso1253645185a.1
        for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 00:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798707205; x=1799312005; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bmRBIgJtzGclL6MvnOz3jBHkVOXRmy0iQ93iTlMZOqA=;
        b=Aa2fvYLiSuj/Jm06WrNtTil8XiEBvnPjNWtu6M30vwHG79NT1GwtN2eP2ajZ+jVhna
         wOn/ZIHDWmG2ONnpMj2DA5NfltYzFP3Lt7epXmXBqzGolBbfyLzQ/3WW1lxC7b2i2PR9
         vX/3zB8sXg88PFYoIpmk13JvIyAPLuPxPoZqeqzvXmiyZ7+WsFkBzVmz0lLJYZmY7iKC
         GkGJTW1oLUl2Rfxs8Zz5p3WnQ+OROPS33ZvpRm5yim/2OcZmJ9A4rXxn69DU3rW06dPX
         uB12/CJB5SUEYMNGIlEkKa4PrqhrFjhdSRwAe1sES36EJWsIgEwH85qp3k3jYlOAtKfF
         CZ+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707205; x=1799312005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bmRBIgJtzGclL6MvnOz3jBHkVOXRmy0iQ93iTlMZOqA=;
        b=hY2BoJ/s3CS2uq72Ckgbadz4zyOeL6YPtz4BTxJldheqrqVDuDb8/FTVMAUfVst9bh
         EELX51UCUJ7DPUQqOGA7otifkMhCGctmbD4XP7CQYLwVfCMiDgC/cNezxMdnYrIltUAi
         8CmUVZWtrITDl2TYnYD4FFsnUuW4YUMonreacEqM7Tc+JTsnnr/SXTRqhFaBbrfNdpdQ
         nGTKsS85Np4zK3hmb0jZXoaQ0VOhhILXMI8s0l27X+h8Z5QSxYYdoMUzm1gjHTzr1pIX
         MzeZG9xRKZGzJLpJ43Zr9RrouAlF80eNdlJQdNKoQHZWnAQqOT+oDbu3Hn+XxvI3T/Iz
         CGbg==
X-Forwarded-Encrypted: i=1; AL+hErFKREiTS/c6CqJNMAWJIS91jwwMEEOlH+is40S/MjfdTcYVRa+1rxJdi0FzFHNGnQhB6mH3@lists.linux.dev
X-Gm-Message-State: AB4q+uFESBYZ/xk74leZZ4LbhPnbnvuhst7ztiAIJPFLqTntY0Vw05W4
	tj3OMYkbjSn1T+y0ujg+DPUv8FzYbPzouCkAvMIUvWbG1BMYlA88m006jGbm7ybkPZn+ovRcUhd
	EdYUvvGAmvQ3o8NhQY0KoRFVx2IJCb7a+KdL7FICi9aSbRMZMZHPko7p/
X-Gm-Gg: AZFdTZe6v9B3AcB9CSs0qgpsNzzU97BznwQf+RWhzrgbFWVBGquYiu7gdcsVMEUTqis
	NjnxwDPKdKReIE0H4WOmZji5N6cFN2RU01sq1IRLm+h5wZMyGqPBWIVgv7st/bugHjEjNF3Nwqn
	OVbMyrXkcx/ACC65/vRj1ah+mtbeJ3bERk4Na5HLcsh+ksGiAYcdQ4NaXpDLCJ2ZIVgtSsmO3bP
	QYG1Z7WLX8jfwDq+vNhKYrHuXG90PlstLRZUyJsko0KlY6FLUHSuVgmIBnYsuh7RRlwMGEbWHRS
	PWCBQfX0WUpN8OUnlMz7kegQdbYHJngdz7mjFDaeZyE9AiZ+gjQf7MpVYK1HO9nhx9hw0fJ1uix
	djmh207z5hXFXs+9oH1qmN567cdMwUE+nobfkU1tpNkspNTDEc+YkH97ytf84tECtAzEJBvaS
X-Received: by 2002:a05:620a:19a0:b0:949:6f45:8244 with SMTP id af79cd13be357-955a2ef3305mr4849301685a.40.1798707205070;
        Thu, 31 Dec 2026 00:53:25 -0800 (PST)
X-Received: by 2002:a05:620a:19a0:b0:949:6f45:8244 with SMTP id af79cd13be357-955a2ef3305mr4849299185a.40.1798707204528;
        Thu, 31 Dec 2026 00:53:24 -0800 (PST)
Received: from quoll ([178.197.218.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1181723145e9.8.2026.12.31.00.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:53:23 -0800 (PST)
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
Subject: [PATCH v2] usb: misc: onboard_usb_dev: Avoid duplicated onboard_dev_match array
Date: Thu, 31 Dec 2026 09:52:36 +0100
Message-ID: <20261231085235.63556-2-krzysztof.kozlowski@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=19404; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=Ur2fU6VGc8ixk+oIY7/1zcMsJGm+d8+/HByLR3N/tO8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrNhfTEmIXr2G/gpGFzntwesifRlmoUwxbmFRGF
 j2PB489zCWJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCazYX0wAKCRDBN2bmhouD
 10w4D/9VXcvaBT7J3wRaaucZ60faQXMOYB1JLa//dBBXAg99L8nKOvGJV+E09pEntr1ITVFIKhM
 lLT77hiypI1tIdzb5Y9pnpIQlkGP5u2fwSI7m0h+yM27Q2pv3RReY3eV8xctKDcFX1JzjtBwNAQ
 21f3lcBNNfusiNG12oHUwJapXvTBMG+s4ujCgCT0XcuNziHI3gnRkzxFZcQ8+JBO8LJSoV5FwbJ
 Z+kvwrzndecPR2crJZFWPxxVjgrbdmh9XBTb8TbzVrCfrxc33/cpc/lSeJ1udx7FZaV+US/F5Wr
 pqUyql+Tj7Y5xcKNIwsFvLdGywp/2RHqPAwXRun0baNmaQCrGJc42pj3/pRg6UK1b4U3n733jCN
 IDE4z7+KxyvkYplPjeTlGXlrBXsFv9urrqQ0mQcjJp84h6es9D49kx3hfIq+OL5TPn3XJqSZ9Po
 9wnxLHq/8mrSCvUZ5cdjFeNepeK3Rp6HIGo81o3krV5d+pwkKYvhUyhhpMELOzOU4dzu8sAci8D
 fs9H1witZfnFZCplVeOejjaOP+eqRIDxbZQBT8S9H0b0jAIsb0CdIagmF/w6fIj0HEHLrrd4syF
 3H+Y4M6U2EIJNS12phi7s/ae/kOMHNg2gfq93VCFT6mHTQdRbIPsHDEGcV0Mq+mOvR2lzdIjEAj bQG9zuvQPhmCB2g==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: YSYP3ZRhx3gBbAQDRjFlSlWZC1ym2sX7
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b361806 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=uyPgTw0bjBTS2cVxpiNm5w==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9k60vneeNlP4bKUajmQA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNSBTYWx0ZWRfX5rvyiwJUB1VB
 DyE2Ulw77x4H3MTqwJVF7Kkt2kULmMw4Xm4qrgy/5gH5D50tqbdRM1j9OGuilv8KhvkoLQCWSAJ
 QxQ5S7nK8URC0Oj4tbjil79kR6uWelA=
X-Proofpoint-ORIG-GUID: YSYP3ZRhx3gBbAQDRjFlSlWZC1ym2sX7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNSBTYWx0ZWRfXz8tgEbh3vbE7
 FkExEeJ2oj7guQeAuHYfMymRxPriQfu4CSs6EPFuh/O4oX37TYHc2f9hRyDPPWOtY/ieMYXDfvK
 fiNnODfsk7zJRfV5U4W4jeFGPaBefz9H1g522g/VZJuaDb0qoxzSFwsUIbogqD8ebdfHE7woCDN
 PWWjgAeu20qRUtw3HjIL1lGFz+wAEqGp/wlKtUuLJrxHnAhvRnpyqdv61ZWl5RXngmK69QSA41P
 41abv8YaPMqpSN+dfifQI4++Jv2Rq7L3QZKiIyStvFo7etpRstasj852nTKloyvtJTfQf3gSBMH
 cOU1b7YdHF8axLsyEtNuqMA9zbxrfGW7R1q7Iao8l1K37f3BAbPYaYdS+gnWKG5BuAqH7z7mSCF
 fQcaDlYfqs91uPcYmos61MsRGY1CAO6AQkWPcLwgsJ9pZojm6g5guyjTeJmCYJ5dsSFLWf3AVUQ
 Tn0G1FVMErJlFbBLR4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310035

The array 'onboard_dev_match' of 'struct of_device_id' is defined in a
header included by two different units: onboard_usb_dev.c and
onboard_usb_dev_pdevs.c, which means data is duplicated both on disk and
memory.  The onboard_usb_dev.c needs compatibles and their match data,
but onboard_usb_dev_pdevs.c uses only the compatibles, thus the match
data is wasted memory.

Avoid duplication of match data by:
1. Moving the match data ('struct onboard_dev_pdata') and
   'onboard_dev_match' array ('struct of_device_id') to onboard_usb_dev.c.

2. Defining in the shared header a helper macro ONBOARD_DEV_LIST() which
   will construct the contents of 'of_device_id' array with all the
   compatibles.

3. Keeping only array of compatibles, so only strings, in the
   onboard_usb_dev_pdevs.c using that macro.

Usage of macro allows to keep the actual compatible only in one place
(the header), although it means that the header references match data
from the onboard_usb_dev.c.

Entire exercise reduces the sizes (built with LLVM, arm64):
 - onboard_usb_dev.o: no change
 - onboard_usb_dev_pdevs.o (which goes to usbcore): 24.5 -> 11.3 kB
   (where .rodata: 17101 -> 3168 bytes; .data 3008 -> 3712 bytes)

The replacement of_match_node()->of_device_compatible_match() in
onboard_usb_dev_pdevs.c is almost equivalent: both iterate under
raw_spin_lock and the first calls __of_device_is_compatible() anyway.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

Changes in v2:
1. Rebase from older base, new data structures appeared and had to be
   moved (jmicron_jms581_data, xiaomi_elish_keyboard_data)
2. Few typos in commit msg
v1: https://lore.kernel.org/all/20261230185032.700903-2-krzysztof.kozlowski@oss.qualcomm.com/

Two checkpatch warnings are expected:
1. "ERROR: Macros with complex values should be enclosed in parentheses"
   Macro should not be called in complex cases, because it is supposed
   to be part of array definition. do-while won't work, either.

2. "WARNING: Argument '_data' is not used in function-like macro"
   Argument must be provided because macro takes two, although only
   first driver uses it.
---
 drivers/usb/misc/onboard_usb_dev.c       | 183 ++++++++++++++
 drivers/usb/misc/onboard_usb_dev.h       | 288 +++++------------------
 drivers/usb/misc/onboard_usb_dev_pdevs.c |   9 +-
 3 files changed, 249 insertions(+), 231 deletions(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index e264dd2c184b..62fc16c8760d 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -30,6 +30,182 @@
 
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
+static const struct onboard_dev_pdata jmicron_jms581_data = {
+	.reset_us = 10000,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = false,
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
+static const struct onboard_dev_pdata xiaomi_elish_keyboard_data = {
+	.num_supplies = 2,
+	.supply_names = { "vddh", "dvddh" },
+};
+
 /* USB5744 register offset and mask */
 #define USB5744_CMD_ATTACH			0xAA
 #define USB5744_CMD_ATTACH_LSB			0x56
@@ -557,6 +733,13 @@ static void onboard_dev_remove(struct platform_device *pdev)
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
index d353cf000d87..619a8ca77946 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -6,235 +6,63 @@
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
-static const struct onboard_dev_pdata jmicron_jms581_data = {
-	.reset_us = 10000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
-	.is_hub = false,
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
-static const struct onboard_dev_pdata xiaomi_elish_keyboard_data = {
-	.num_supplies = 2,
-	.supply_names = { "vddh", "dvddh" },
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
-	{ .compatible = "usb152d,581", .data = &jmicron_jms581_data, },
-	{ .compatible = "usb1a40,0101", .data = &vialab_vl817_data, },
-	{ .compatible = "usb1a86,8091", .data = &wch_ch334_data, },
-	{ .compatible = "usb1da0,5511", .data = &parade_ps5511_data, },
-	{ .compatible = "usb1da0,55a1", .data = &parade_ps5511_data, },
-	{ .compatible = "usb2109,817", .data = &vialab_vl817_data, },
-	{ .compatible = "usb2109,2817", .data = &vialab_vl817_data, },
-	{ .compatible = "usb20b1,0013", .data = &xmos_xvf3500_data, },
-	{ .compatible = "usb2207,1808", .data = &rockchip_rk1808_data, },
-	{ .compatible = "usb2207,180a", .data = &rockchip_rk1808_data, },
-	{ .compatible = "usb3206,3ffc", .data = &xiaomi_elish_keyboard_data, },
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
+	entry("usb152d,581", jmicron_jms581_data)			\
+	entry("usb1a40,0101", vialab_vl817_data)			\
+	entry("usb1a86,8091", wch_ch334_data)				\
+	entry("usb1da0,5511", parade_ps5511_data)			\
+	entry("usb1da0,55a1", parade_ps5511_data)			\
+	entry("usb2109,817", vialab_vl817_data)				\
+	entry("usb2109,2817", vialab_vl817_data)			\
+	entry("usb20b1,0013", xmos_xvf3500_data)			\
+	entry("usb2207,1808", rockchip_rk1808_data)			\
+	entry("usb2207,180a", rockchip_rk1808_data)			\
+	entry("usb3206,3ffc", xiaomi_elish_keyboard_data)		\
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

