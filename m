Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759426;
	b=HiT0MkLXF3LnY4/YonQiV0Pw8nrg1PhvBmEJdho+9SWQ4yaxuGnZE0S7oaM3ldTaNI0t
	 QBePuX6bEzm7a8O44vPXcLcJ5SJs0uu9gjhMi26pD0sqdd2GhUSfGAp+9cfXmZXDAQICc
	 hyZFc78sMvuPMZqoidiZ8hFzqEwA0nAA87eS0UlztEldLCCto/wf+hqEuzCIVodYj3jha
	 KPZ4zH4PH5J5JhuOMYzhQD3EaiXuvBV8f1wBAB5U1h7vGDt8XaJI6hRIZq7qBUZPvj/Rp
	 vBxXDMm/1NdcjstoeWZQQPvv8fnwaVIokL9i1U3T/KgUlf6CuX7hiuE8KSsbCfhKvsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
	b=kthEXvVfdvd7XgvziX++tFho0N2yeI3xHoF0lTWBolSOiYx/do/MTUMSSZZxuPbiGjDh
	 qqoM1zECXMvFsoi9htDcaYhoFhVx1RH4vm3uccpTQFG+izYIgVj+aTTIdam086oqsDfmZ
	 188223uV1XFhkBFe6ZSQakU8i6mImISpyS9R8Rz1qdhKN8klk62SyNBwz+ZHltUy4axXA
	 6dvwow8FL8sO1xAwSO2lB5I5uarDSFDpADUat4CXgb0m4yPku4QxeGW6hX8RxXW7kmz6s
	 InCV+Fk4LgfU93qX4MxIvf+03s4dN7feRh2sJ6ICQbh3EpPfGgaqrDmI+J4wsVc9rug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YG2hCqMD;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFAD606A338
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 09:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFAD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YG2hCqMD
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1606722a91.3
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 01:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759426; x=1798364226; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
        b=YG2hCqMDZ8PwgX29Bqx2159Buf5enBWoGKPdmTkV0L/EHFOcU7f6JAcd4MI+a3fsqF
         jCG24WpQJhsFGAyRHK4NMtes0u7EbGaBXvoBpJhPC/ro4we5SWQ/PR5+zVhC3MNJaoxy
         Xca1yntt5b+VHUJe5dONLarn7DA6j24ESXs1SsvUM2jKvLkDPRwtm0Hp6eS94vujBlDN
         3wjKxIsDPTIuqeQ5CqDEYeSVwdFYuLDJsmct5JHlF9bqoUM0ocXNNQWhZ6PG5cdkOG8S
         DroePHwKO8UbolsCctO8jQdMdL/CsLtQJ74YvXkdn2PnCkYJCgz460erd5TgOb933TpJ
         EYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759426; x=1798364226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvEzbyqt/yMiRFNGDP+TcoQSmMfYfGkRYEGGEV3AVSc=;
        b=RjdYH6FXonngHlBbQ3BvEmUyYqnt6Jt9HqYUSDQsSftL4/d9ag3EWk+b8yRfn0/F5S
         /3y0yZPQRXTsacMwggenhY29IiBP7LuTpHtb/m5nZYOCXcx+vK2IPm9PfzE73e+T592d
         LFmTLgAFGezjtVbGHH7V4S+tweeWvXKfgZgkQzWplaLo3xlSAvj39czVa2NUfs743duF
         XQoE5KhwupTslINH8HYaxsRg04hR+Zo+GWEGbLca6humjCgW8pV/Cw/UBUk4R9zRCpGs
         tu5iCP3AyxrFcVKfcpCg1wMYwVXEpkDOfE3LemU5iinQaWe5tH/ykpYs2VppwRCo8XGN
         WGBw==
X-Forwarded-Encrypted: i=1; AL+hErFm1Q2rBJ5RSeyDzaYSSNHrV99MT/1l6AZCqj8gKdBJh6IHC17zGdijmVSEL0b1Nt9BVUBi@lists.linux.dev
X-Gm-Message-State: AB4q+uFDxp0zGI/QZuZwIyBfiGEitbS5fcY9gwp6Q02/9teKmihdD0Pl
	fv+iKb8glDYF2f04F5WCr86WtxXv4JnjetGpacc9ua8tPgiOg6ONNehQ
X-Gm-Gg: AZFdTZdZdTadDDWTaSoJQnazpjdHpySwBXmJMpTVwuiZdCOoChIZtoFV0shpylq69ig
	mcOK+7D7FdV/vKlR3H172b39FwBfc2LpYBZOxPA+qnrLWferTAlpukcQbEHDVDAU6YikhzalNeQ
	CIhFwNKixaPuv9kksNB2Pan5W91u5zH6TI7zOrVLgSL1jEgNzjF/dWhOq3d1ehRZtC+hrX7FA0r
	bF4KKqEGAe9IulnaNc3/1V1KwJInCRx4B9foUAKsA/t5CTwM1g1yOn2zo4J6AbSSqe6tRREYdTE
	3IcI6GwoLV/sn8xX32p4VG/KrR7D0Shu10ZTxYxzBK0lPu74UMoKOcse8bcMyN3ML6HTDIerNm+
	SfTU1wLc3ejKpxp6PvodEwXq5uW7m5H+jGoUqp/p1alUxpYZzYNQv4/jpmVNzGQsx82xhHlhMC0
	s7ZqLwQ2htLeIMYa5eEiWjfkdXJes9FUO0UGuhRqJlU+ds+n71U4WmVNIMvvQBYHwTj4Xk+H/WS
	n+2N/t6XgQzmNEBt3xLENvLU7SDPxDs3oI6hAOeie8ZVXAXze81msL1YyGxAsqT7SRFKa1QqsFB
	xsfSKytoPhoImh6uzxiZg1ZWTnouBqyATLzE6k/XdsDVf9YZ+maBbiXvXA/fkevfiXTph2onN9b
	MGGSflGXulFW6Dx9Kcu+iGWbUKk07H74PfRLPXjlT
X-Received: by 2002:a17:90b:3810:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b9b35f1864mr2968635a91.5.1797759425565;
        Sun, 20 Dec 2026 01:37:05 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm7757662a91.8.2026.12.20.01.37.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:37:05 -0800 (PST)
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
Subject: [PATCH wireless-next] wifi: nxpwifi: Mark region code mapping as nonstring
Date: Sun, 20 Dec 2026 18:36:57 +0900
Message-ID: <20261220093657.31143-1-mahaerukakiwa@gmail.com>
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

Annotate the field with __nonstring, as is already done for the same
structure in mwifiex. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/378
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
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
2.55.0

