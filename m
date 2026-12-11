Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955842;
	b=gL/987s+tr3qYxnib5/DwWGF+S7Zd4pyPKrXKI6oo37PLuUIhyxW3sXdTusRJsffGnAc
	 GF/HD75ssMFyJb9e3fNnOBY3rOexQzgccCT5+zcR3hb6df/t9mubU3mNVHytqzNkyiXnA
	 lLa1l0toIl3EbNlxHyFP0GttpmtQxON8qK2+oP5QL/V2hp3+uOVzFK1nVzkDbQiEgcqbV
	 cCsB41Lc+wpXXobOm9y3LUJtjRb8CKVFRagwHJfO6PUhvglTsGK0pShq6tA3QUDV8/3PI
	 Yt9uA15DvHN48tgKsRrTqohzmFtksTuUVcG5qOQozJx8px5vNgQ5h4+0SVliZkRW/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
	b=oJvtI38mrFuo6nc2HXEXP1MbIe/e5If9KVNXXRMO/a18n4+cOJ7bd4gcn0oM3ZzkqoqN
	 YYziPx0zPc/fO4YGpb2V2ZgHweuz/RizfSc5MQEhyP2/cvvILFZMsM4erJOn6sYVxTUT4
	 4bffRg9OS1OGy7ys3K0F8ZH3Xb/sE/QRCvzOPv7OxAY524du4Pcn8OBLoWNZv0ZaCjVzI
	 dH11qKaMoSisr54BvCULzN+0aLqjX5FUZqjiAKdI1mRjlfIfYp/N3fVAXBwJ+xSDstIFg
	 NKAPdTM6QxOd1urxFQibpUYvbenfqLP58O5fPMMP67o7v7mT0H6Fvsh23GYSoG4vNjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPBwM7nE;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0FB606A32F
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 02:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPBwM7nE
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1068808c88.0
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 18:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955841; x=1797560641; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=QPBwM7nET+/l7H6+PMn1y+mxt+DZXNfnKW5LALE+nSpuph456EpQn+5TCMgEGqwsAc
         MuIzb8mtibFP38hKTX65z9yrKKtXGn480PgzE/hmCg/AyOdckRdmZWGTySNHp4sHx0ME
         ThWDFZc8fI3nds2F6Lv4z8doz3RIX7QJPYGtNTCAsu2SBi2f2ClxifmCM9DhvxGctk6H
         Tilbdj4JKYpExdhvQQDnJSVheqpaPb8Nre40rlzcuaG2dauzSKb8CbR86Bn3sfB8LdWl
         RjYSOs3yi0ocrKEqz9gRg4Ro1t/l9JQdxK4F2ydhnhRGwx1WJ1b64T6SxzQ4Y5m8U179
         J7/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955841; x=1797560641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=AluKPOOmGmHtsXw8M8yvKn/4TJnEF4ydAYBz8qGVq2vM0Fky+gRVx2otuUq9br7Y1Q
         gVq0FvNaxoQg4qFiWj9DLcj9Uc9CGU+o5Z8RrjraxZviCC+fh3fjfvOh2yjYZy1n3ggd
         XjnY9HZIevpuOQ0oJn9O7FQXJVQLyxWFzfbuaW9TiWf1UJblAWZQIgw9/xMh8gKUYrOZ
         dyGCZonXt4xP89fZyVWcoFgXbnOUOtu+I7ZuBviSejLOanRSHCT1Y+fCWD6tfesccC9i
         X44Ts9GYs49ghGdbZ2qc3h4vNb9SSEzeyQIoTwcgv02YFMx/eaxlbVCOrOH+DpepbDKf
         lzgw==
X-Forwarded-Encrypted: i=1; AL+hErF1u89zicDW1SVwHy6ipEecaQ8XbsgDJNHks0djtvYvuBX/zsHuU7EDFqs/Zbe8ipUwJQOB@lists.linux.dev
X-Gm-Message-State: APuU4Z8KaGsykT54SlxpSXdD9kI3QGGpx0j5OJ2/za2OFMcYD6982yv5
	mjAL01PD/9ISgdR2jZG9HZeUNBsdGYD2z7lbaUGPZahYwtdRkkSlCoS/
X-Gm-Gg: AZFdTZci1ci72bxd4ksQUYl9UJRRk1wUBFf+++cNsnuMXJ0uphM8EG50H8IOG/ZC0UM
	zypuHPH6d3+DKI+sXo2ev+5+Uof8xfX8ygfkQ4feZQncUEJxao/qbbWBlntlGD72JtyFHJIM68o
	LfjC9bGoord3enj/T3Gwqd+Nllnzk5aXPsdSnpVqPVYI+npeu/j8fWrWZcgbhOuJlw3f1fZaM/v
	Jc9Hq1exWIqjukQhWqoZ/sNGUINuxv9EXrDotypE2UPqdwS4Um0iIv7rt+iybQ1Z/lZJSA/g3EZ
	dmhLrc6s9S9NNsDeJxgq6hW83N3qrJokgNpwCiM+M9FLjPXmJUrCrEGCHXiBuo4n/s9xbM+gxFC
	EL/Z4nPpRqs+clw2hoI5gD4WZ3ppgj9QGR5MrfhxdEFr8LzTmr9hGOLKwhs4C9w2OqQp3I7M5kQ
	1AcofWRvI8eX76fdf0tUX+zk0YHvnbcsrvlfiImmQ30YsHS09k0ZkSiDha34V4ESS94FVOX/re4
	ER+PKXNe1Zb0GMJE0uIaV3S+tCvhxkBddO5UF7AATROXeovmFcRfeZvLkx+r0UcHEO/T+1V3R2t
	X5w0psrlmfbesEpxo3xYNXi9QH3nZdxV0A3f2REyo+BMpm8=
X-Received: by 2002:a05:701b:4248:20b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b614dae8c8mr1305211c88.24.1796955841399;
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
Date: Fri, 11 Dec 2026 07:52:26 +0530
Message-ID: <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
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

The AST2600 secure boot controller also provides access to its OTP data
region. Reference the NVMEM provider schema and use unevaluatedProperties
so common NVMEM properties are accepted while unknown properties remain
rejected. Cell offsets address OTP data rather than controller registers.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
Validation: dt-doc-validate and the selected dt_binding_check target passed.
The binding target used dtschema 2026.4 with a local diagnostic lookup fix
for trailing # in schema IDs. No validation rules were disabled. Two
unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
The valid example passed, and an unknown-property negative control failed
as expected.

 .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
index b8c5cac..d8e19c2 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
@@ -13,7 +13,12 @@ maintainers:
 
 description: |
   The ASPEED SoCs have a register bank for interacting with the secure boot
-  controller.
+  controller. The controller also provides access to the OTP data region
+  through NVMEM. NVMEM cell offsets are byte offsets within the OTP data
+  region, not offsets within the controller register bank.
+
+allOf:
+  - $ref: /schemas/nvmem/nvmem.yaml#
 
 properties:
   compatible:
@@ -27,11 +32,12 @@ required:
   - compatible
   - reg
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
     sbc: secure-boot-controller@1e6f2000 {
             compatible = "aspeed,ast2600-sbc";
             reg = <0x1e6f2000 0x1000>;
+            read-only;
     };
-- 
2.47.3

