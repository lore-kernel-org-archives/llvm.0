Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039822;
	b=p/s3j3MnW77lGvlM8HEwMdRPpOvjFNo5DOiDfqsy2IdKsy5RnFFYpQyw1zuImVYpaCf3
	 +sI7UVYjQS/CFANUCy9GTDckWYE+yN/5ZpPLTutaKm0iFPQgCVEBgbSDi2Lyb2lHN0AYg
	 SOQU/jbkITTYPRLsxH/ENMo7h6aOdXz+KHRx5xQ7uRKAD/TYtWoetyW9c771MZHQI5ODR
	 gM9B//SaYdEJLyc6msVhsc/WUcUFxNHV6qe/hGONo/IOiJSBxfEIanVaNM/nRy6iStfvc
	 B86cipcDOuDqwhRFEKWaFMHzShejtOyP4Of1l43pGk7dH3C1Cko+JHEqymdmgXMpHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tgdWqMPdlqhpEDmI2R4kxGqX4JDjvApAI8wuTPTKpds=;
	b=di5cbQQzi2WWdIfrn4eg7L/FK7FeIF0g3878Tyh7EbSbeY1Eja81bJUVY50mHPHhlZcG
	 mVVnzgcGyoFNi9Un7R8IAtWgZLRunnv4QptxP2fQLYIA237PC36GnCUsUQiXy0xoRfkYW
	 zeQQ8x0wz8NXnqU6yB9TaoK/ugD3ZkW1su/eCLJSIbXLRLBFn6CO0QFiUaEiIpHpAnTgx
	 Byah1FFA0q+7Pr5Ytlkkt4kNqL9s3o6rNfDKLFuFMam4UfgH8pa72ZIGT4pJP4t/6riiL
	 Jq/70der64aLM3K8fAZv491+QcJ7P3DIIcJLzEJcoMn51dV7A2ogFjAGayaxL1YPZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfliu59h;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27095606A325
	for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 01:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27095606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfliu59h
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso2244954c88.0
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 17:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797039821; x=1797644621; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgdWqMPdlqhpEDmI2R4kxGqX4JDjvApAI8wuTPTKpds=;
        b=rfliu59hoqxBq9KhUspwJDKQ6osFTrpRatMpFBgxRlZkuNoPk+OE6creAms7a801uQ
         ul8On4VaGZibeaf76BimYD9dCUJPkdKaB7hfoAPKQAo73YdD5VcxPC0sH2NLfyFbVNM+
         G5ik2Iw+R2eErAgNxyM3QRJiDNM+ABKJvGE9p2Ygnf5ehR5+0xFmfCADIxy65uArLV25
         is48BBnSXWAMs3cveKfFL3HOW87H/025VxwXbED+0hBdTO+J0G6vie72cU5mJHla8amq
         1rSkQ+4FRxZjmZfEJpQ5bp+8n2Nyf9bXRyWO14Np22UTSdvjm42qrucYS6ZUtA4Aa1pt
         VRDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039821; x=1797644621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgdWqMPdlqhpEDmI2R4kxGqX4JDjvApAI8wuTPTKpds=;
        b=N8ADvW3uCX3oJbL90B9zxH9fQT1Xdx7AQazLvUkyMtv++VyXZG/WxH0Zlajqb+Sn1G
         ACgq/Rxah0Ikaj8rkPtlYXRYryt/P9PvBruU9Dzt9jWGHh636ohj+X8VdRvyf3lmBnz1
         pe0pf3Hx3xlFEW+7uXeCNMX32E3M3ZCJ0OK3LRztSUr2/orXCls8UeTinLL+UYBxDyB0
         Tfsan2oPoG2WwUxEsaIy/vb5qRFb5kS4hAf2i11grB5QmjK//FxEWx5sYilxMWhW6W6Q
         AMnqO7TxldGpyKPaNIjUpKURGdl95cvUyLJ38mqmIh09t8cf9B/XCCRRIqzX360phorf
         Wj+g==
X-Forwarded-Encrypted: i=1; AL+hErEBzvzXgqn26zojhCcPTAZy06Opl4hGMepFfUhCJg6AnDzPvXJ2ELkKzX+d8AV7v82/jvIP@lists.linux.dev
X-Gm-Message-State: AB4q+uGXdD1Wz2idL99Aaparozwr/mq1gro8lXWJL7W5H8L89UUuM+Ba
	enIeE5ZyIaGO+Vvy/LzmqKC1JoMenmmbCIT/nBA2X6ZV7E7PMuFmNyoM
X-Gm-Gg: AZFdTZefUYbpJFe7ldyYtHcIDVLdnFgsQXAskriH0Bvt5Ndv5zZOx3WuNn6MEDgWpty
	nCGjCTx30JslrPtMv6d7M9W9/3j+50wJmTWn2E8DVBCwoS9+ktgC81H/k+lh+TSRjFwBnDW+Uog
	FY7/CJnhBSmXcux9PRtIpNPs61TufgOFaIV5Fk3DegXmi45AYn1/UdHM02M7mvEL/zSf8hACn6H
	fLrfkPbuyT+54yfAP+VaACigppE3p/dP3dZhkjJG0y6IyA/YJEhFNeCYQlFCKY2xmr0r4uDvVNC
	mseNBxFxX3vx1NqNqPW4H97Bd2raxfraycCK3YegcpBSmrOTWh/pHtlXUThBQi1qz2X0jwZDa4e
	KJeNykdYHH7SkvzguLBs8QTu/Rd6vzn8CRidYHneAGhnrou7EJfokv4e3x9wqNTXvFIXgU1AOGz
	qmStLUBBNLKFN877720IFgqPV9GR5cttsdU5wN9lc5NEzZKDRnmgpmCRoi6GbbpGWFnmid7ny/c
	l+2lkfguYBTMi+oFJu0v2zVsX8RBQ4XQrUvI12kD648p71IK4JHzInCDrptAOqzEWaOTd3ubNQq
	2yGsk4A36HI3ErWph8HW7vyRgr6nwAa0XN5d86VxivKkMFUVzVkESv/a4yRT1O5kiS3RqPY6WCt
	E6iHrcwy3OdAeRbO10vAwc2WuZP02ybzZ15gy8XGn0pk1XfXNL3oggl595SUDq3Vh4xFW2X20pW
	LB+o2xJKbDTO64fCG04YjSniuELnfx97LLceyBcDeOm/Ayg4PVcN2EKoj/09E=
X-Received: by 2002:a05:7300:231c:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-389f63aaa1amr538966eec.27.1797039821181;
        Fri, 11 Dec 2026 17:43:41 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm1441812eec.7.2026.12.11.17.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:43:40 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-wireless@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH ath-next v3] wifi: ath9k: mark static lookup tables as const
Date: Fri, 11 Dec 2026 17:43:31 -0800
Message-ID: <20261212014331.730781-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

PN9Data in ath9k_build_tx99_skb() and bits_per_symbol in xmit.c are
fixed lookup tables. PN9Data is only used as the source of a memcpy(),
and bits_per_symbol is only read by ath_compute_num_delims(),
ath_pkt_duration() and ath_max_framelen().

Mark both const to document that and have the compiler enforce it: a
future write through either name now fails to build instead of silently
changing the tx99 payload or the frame duration calculation.

No change to the generated code: GCC and clang already notice that
neither table is written and place them in .rodata (or fold PN9Data into
immediate stores).

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
v3: reword commit message: describe the tables' only users, drop the
    .rodata/optimisation claim (codegen is unchanged with GCC and clang),
    fix PN9Data continuation-line indentation.
v2: mention bits_per_symbol.
 drivers/net/wireless/ath/ath9k/tx99.c | 16 ++++++++--------
 drivers/net/wireless/ath/ath9k/xmit.c |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/tx99.c b/drivers/net/wireless/ath/ath9k/tx99.c
index f2144fd39093..4451e03111dc 100644
--- a/drivers/net/wireless/ath/ath9k/tx99.c
+++ b/drivers/net/wireless/ath/ath9k/tx99.c
@@ -39,14 +39,14 @@ static void ath9k_tx99_stop(struct ath_softc *sc)
 
 static struct sk_buff *ath9k_build_tx99_skb(struct ath_softc *sc)
 {
-	static u8 PN9Data[] = {0xff, 0x87, 0xb8, 0x59, 0xb7, 0xa1, 0xcc, 0x24,
-			       0x57, 0x5e, 0x4b, 0x9c, 0x0e, 0xe9, 0xea, 0x50,
-			       0x2a, 0xbe, 0xb4, 0x1b, 0xb6, 0xb0, 0x5d, 0xf1,
-			       0xe6, 0x9a, 0xe3, 0x45, 0xfd, 0x2c, 0x53, 0x18,
-			       0x0c, 0xca, 0xc9, 0xfb, 0x49, 0x37, 0xe5, 0xa8,
-			       0x51, 0x3b, 0x2f, 0x61, 0xaa, 0x72, 0x18, 0x84,
-			       0x02, 0x23, 0x23, 0xab, 0x63, 0x89, 0x51, 0xb3,
-			       0xe7, 0x8b, 0x72, 0x90, 0x4c, 0xe8, 0xfb, 0xc0};
+	static const u8 PN9Data[] = {0xff, 0x87, 0xb8, 0x59, 0xb7, 0xa1, 0xcc, 0x24,
+				     0x57, 0x5e, 0x4b, 0x9c, 0x0e, 0xe9, 0xea, 0x50,
+				     0x2a, 0xbe, 0xb4, 0x1b, 0xb6, 0xb0, 0x5d, 0xf1,
+				     0xe6, 0x9a, 0xe3, 0x45, 0xfd, 0x2c, 0x53, 0x18,
+				     0x0c, 0xca, 0xc9, 0xfb, 0x49, 0x37, 0xe5, 0xa8,
+				     0x51, 0x3b, 0x2f, 0x61, 0xaa, 0x72, 0x18, 0x84,
+				     0x02, 0x23, 0x23, 0xab, 0x63, 0x89, 0x51, 0xb3,
+				     0xe7, 0x8b, 0x72, 0x90, 0x4c, 0xe8, 0xfb, 0xc0};
 	u32 len = 1200;
 	struct ieee80211_tx_rate *rate;
 	struct ieee80211_hw *hw = sc->hw;
diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index 3413bb4906d4..b644749f01c3 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -41,7 +41,7 @@
 #define ATH9K_PWRTBL_11NG_HT_SHIFT      12
 
 
-static u16 bits_per_symbol[][2] = {
+static const u16 bits_per_symbol[][2] = {
 	/* 20MHz 40MHz */
 	{    26,   54 },     /*  0: BPSK */
 	{    52,  108 },     /*  1: QPSK 1/2 */
-- 
2.56.1

