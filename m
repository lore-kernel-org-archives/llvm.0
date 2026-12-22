Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920268;
	b=OujFBOIVH+viNhuJMbaBuQSOIaiWHcyIL56MP7aw/PP3Zgj7Dqi7IV080OqIVbUJfoup
	 SbbD/gXMu8I8vZpJHXCgEC/hrf6xzVNkVGGBCq+Ro/uhA1kwdvwwlbmGfOvBmbFnwDKBQ
	 FXbdVMAK3ouzwUP+zanvICtF0KVozW87dFPhjuf68FWVMhwSfEtIq+DXcXSLlPptx72Bs
	 MTxHl/unHyUo8vxpNxiGCcZoonqq3BAYTPR0Lxu2WoCPt7Qp3fmLetQaL5xJkw6+XqQM6
	 vQem81PbLbRiSBlO59x5kl5k67iPeiMtDfMRJF3OuUQEhcO+yPEI5z8k7p40FMirPAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
	b=Jz+bnaJnXkpy4qmD+PrizCHqXid2Odcss8UnFwDnarBMcnzH2eKrcsxFp0lMKgsTf2x8
	 D98vch9N9QNz3fKT7SMHq4tup3+QHbt9VsCGc4jSqGpWk4d80/rluFkLewp7Ih1qsG3/d
	 aXyWX8c+CgtLf3pJiGYtURgCCCZMJ2FQeguj1kgMSj0uLn6mF3XuR9eYV8+JckYRG8qxT
	 cJRtafpEzfZH55nRFRoieK3XtN3l2cmdpioHsNUoW3iHkrMNdUk7abkCcgrwDKTg0o6c2
	 AhW8rE6WZUqtdL2AyUol6SCqjJfB2snANrvuvW6jAfmXTmsRpC1fhIuM2qRSLJuwMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WJT0Ck/j";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403FC606A33C
	for <llvm@lists.linux.dev>; Tue, 22 Dec 2026 06:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403FC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJT0Ck/j
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso535739c88.1
        for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 22:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920267; x=1798525067; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
        b=WJT0Ck/j+y+oQCZPrunBrrnpLUgsQ0Wkfif3fiQuGW+3+kIAhfw+Fbr4+Lab/bNi/a
         vGqTwTNqMLF+UcjDSgAXmaPm8lvC8xjYCB+PfrLJ9ZDGuvt365pN0YsyrpxOabytvnTX
         quaz81eeXg1pIe8FcbfbQnzL9xfIyufD/R9ucJfBV9jzAkBHj16NEoK+Ndh8dRI0bBOI
         5rD0dDmxBFyN/4mzyIRpeY9DEyK2aPUmucpKfuzeRhcBuGlg5NPxrZsxm5mGPOYyM9en
         HjE3uv4dDT/Off1LxGB9J3UG07QStTSMhYorgmzZXoku7ybJ8vn0NjMBPel5tzdDhtSh
         NpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920267; x=1798525067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=168IDNDW9GjVRgQbyJ9hWlFgn22i1ZU6OfYqNVDuJDI=;
        b=ffdsV7MQx9H0BvI4sOmAHl4v1VS4Uq4srQEtAo8EYcoxKuEwqzyZEpGzhAjQOvLMKq
         NuvQPzqObkg0aTrpllEMgNU8JDnO7LaF6a6yehNIb/J5kDKD0A0y7v0uFY45wHAJVyPg
         6vJjwft2bkQkt4sbZdlpMNpIGD3mraE1uHgELf83H1EzdFmh9TqTDRSD4OtwkJ/Nh5VN
         UlCIflqrdAsLeuqyUB2uu6DjJI+Qd9KKaV/4p6zChHyA14ZBqzp4wLsuvuAcpmGuaq9q
         DNhgrF/tge0ApGx7TCuV3N6Y30dEK6MhbkJEjJc7d93rMYh2kdMDXtOyej0AAP5c5YNm
         QiYQ==
X-Forwarded-Encrypted: i=1; AL+hErH0vLk18kGo7RpAZ8AgSoscfFIthh+PBqxeMtuDa4zCKHc4iNSHS6mCDVyHoe3miqDx4/pA@lists.linux.dev
X-Gm-Message-State: AB4q+uEDD7usWyS99y5CYAzc4d6GIm1Cs6TJD3A2oBTaFjMvMw8RCEvG
	VkVbRyHBZPfsXoDgRbz112naUT49U9yEOMYjePPZN+TNfVmK2/NQr7yl
X-Gm-Gg: AZFdTZcWmRxx/nGsIU185kTUU7kqpZzONxD0vBFR9hZVvZ84u1j9IgCe+h0nElXh9xh
	2Ekx6HV99kupkOxCuLj1SBoGs5pDlDSbzYcPoLadckQVJJE+WG7sLvgX6EnwmHRUsvFev6QEv/M
	UxAPlw3VFeVAvRNiCqrtV1+56giiUJsGahQw5rmWGYOiGE0zqP3bmBTM5sEbHgfKL3Gr0p0JYTM
	uIBvJTaTPhFFjAecyYThHGPe7YOS4+LIpjPB4wgpXSQJgxXRs8IwK1v6W+JRORWohMe0aHxOG4o
	mdYZ6e0WjrbbJ7R9cbh1dtcpYPG1tCX+HpzTKRrzH51vXrydKt0ux2/QIdJJsvrh8EXVNIfYe99
	g+mhohkbu/vevs0P9Vpzg8oh6H77HbbBTobbDY6NYPGnYQclk67eSXIOY/tO5zMDZj2NwigPtDg
	2SlSXc9trHcWBd0vSMpoU4iqMt2lxKuL/2JV9b0lFladiYTrplNFpeZcWDn+tEObpz9OwyBN7KU
	HEJ5RrKnrrnmlok5BFHM7ic3PVIwuUjNONFwH6x9PoYPjSbe0bXz52XWm/coYUVnqdyh4TyMy2P
	rvf68LJ2Q2OZFOctCOLa/0ME2QgvldOVRlUA0XzrsEgUKOxl+qsXzRnnHyfdIEM7ize+X1QnxzY
	HZjEcFQ==
X-Received: by 2002:a05:701a:6958:20b0:1c3:b66d:e147 with SMTP id a92af1059eb24-1c9b7db1eb8mr1027977c88.23.1797920266690;
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
Received: from localhost.localdomain ([133.10.152.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm33416595c88.8.2026.12.21.22.17.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 22:17:46 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jeff Chen <jeff.chen_1@nxp.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	Johannes Berg <johannes@sipsolutions.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH wireless-next v2] wifi: nxpwifi: Mark region code mapping as nonstring
Date: Tue, 22 Dec 2026 15:17:33 +0900
Message-ID: <20261222061733.96580-1-mahaerukakiwa@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The region field of struct region_code_mapping holds a three-byte
country string (IEEE80211_COUNTRY_STRING_LEN) such as "US ", which is
not NUL-terminated and is only passed to regulatory_hint(), which reads
the first two characters as an alpha2 code. With
-Wunterminated-string-initialization enabled (GCC 15+, Clang 21+), GCC
reports for every entry of region_code_mapping_t[]:

  drivers/net/wireless/nxp/nxpwifi/cfp.c:138:17: warning: initializer-string for array of 'unsigned char' truncates NUL terminator but destination lacks 'nonstring' attribute (4 chars into 3 available) [-Wunterminated-string-initialization]

Annotate the field with __nonstring, as was done for the same structure
in mwifiex by commit c04d96913c88 ("wifi: mwifiex: Add __nonstring
annotations for unterminated strings"). No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

Link: https://github.com/KSPP/linux/issues/378
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
---

Notes:
    Changes in v2:
    - Move the AI usage and build testing notes below the '---' line, as
      suggested by Nathan, and clarify their wording.
    - Mention the mwifiex commit that added the same annotation, as pointed
      out by Nathan.
    - Add Nathan's Reviewed-by.
    - No code changes.
    
    v1: https://lore.kernel.org/all/20261220093657.31143-1-mahaerukakiwa@gmail.com/
    
    AI disclosure: this patch was developed with AI coding tools (Claude
    Code, Codex); I reviewed it and take responsibility for it.
    
    Build-tested: the affected object was compiled with GCC 16.2 using
    allmodconfig for arm64, x86_64 and arm on next-20261218 with the
    warning enabled. No Clang kernel build was performed.

 drivers/net/wireless/nxp/nxpwifi/cfp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfp.c b/drivers/net/wireless/nxp/nxpwifi/cfp.c
index 9d18bde01..cdacdc0c7 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfp.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfp.c
@@ -131,7 +131,7 @@ static const u16 ac_mcs_rate_nss2[8][10] = {
 
 struct region_code_mapping {
 	u8 code;
-	u8 region[IEEE80211_COUNTRY_STRING_LEN];
+	u8 region[IEEE80211_COUNTRY_STRING_LEN] __nonstring;
 };
 
 static struct region_code_mapping region_code_mapping_t[] = {
-- 
2.54.0 (Apple Git-157)

