Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796454919;
	b=urayZnNoat6bKmfH8pIn9zPUlGNq3UeZtCt9K8YPyCquAbedLcvP1RM1sXDhn9dYZ/lw
	 V/ae6aAe+M5EazjlV1atnd23nGypYW8tPcAAIWtlfzlc/oRKO/lVruwpXCKfzjp0ms7hl
	 kevCBHKrwd5VC8wG8JokewhUkkfwqLBDQr5W80hSViBbHnSyhys/YDb5b77LpPpvQJi3b
	 ZHLymH4b9CECItuZtyE5HxNEUAjpbhGWT0IabYfjjeyHRmVLdPrQamJRKbfrUk4tux6cp
	 yxJIttlv3+7qanLgbi3qvtz/6KbVxTaohoOvnmBoHhcF1EERKIc09zW5a8UsZqaYSAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
	b=tf+pUJEFvfzEi169H82zeyZdxb4zrYCHbrCFhLwMtLKZ3m2sC2HDMXmfita354pRW03N
	 3kcf9WIn7yEb8DAbjiEnWEyX3D9ZodDSpQDRMViGMDHtCFv4u8FWfhiBzzx1BfKFMlwkr
	 isNKbZOQ9dGxIM4Q7wSimNGnWB/vLjdpcivwH/TIpTO+18mG+pllVg5bHywLBwebgC1dc
	 FgzNhWdL5ri4xJluPuEYgkAEiGTAgQ2oDGEJsDZjZd+JOEG/vOIgNCf4nPvvdPJNdQlkC
	 26kfyyxpVZ3J38ttv2/Hk2AgTxjoP6L3BOkLS99dBDliEoL71/9K1Rd5WFEXqxgB2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsEow+m8;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FEE606A332
	for <llvm@lists.linux.dev>; Sat,  5 Dec 2026 07:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2FEE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsEow+m8
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so396363a12.1
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 23:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796454918; x=1797059718; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
        b=IsEow+m8rNTvoeJr+szKH8tG1bh15oug9TcjTelKwzoJo6AEkeA7iKA0TBTo9HBAhm
         laqfhJW3TXes8EFMfcleZR5G4NTjBzpnes5W0BDt9VrL8zOT2Y9T2ITIolqpDxS49Dbh
         K71x6rIPymGGMHtRprwJwY1CWEOSUWeCGXGsXia3ZpkXAwFSi9xeXw1uZ0gKzEKLVKmI
         1aF5+vmOjUk9GbwB/I+fxesoMzy+8sV0fEUYlxf1qPMsgjhpsdMqkSzjCf9thIu5Buv3
         TEVlhssi3r8UW1i0AsFTU0KM9KZcl1Wk5VH5+ag2Ec+QyZfjXXudBNFzVqyfS4oz4i8u
         CTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796454918; x=1797059718;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
        b=Av1Efyc5Og6vMP64yc0242en+iOz4oUQrnwUivbcLbAl/LU5luo+Y2Sd5gDgueJxN6
         AXDDJfcRdsYpQwSu3jBE2ERih5N8ZzWhxNnml4OaJ5QjAMFGFPNM/3jV/zHwu2dUJ63J
         59AW+vZYV4YUn8+WPZ9WLfATuOEpD6U0N238gEMTbXT9T7b/uQFKLDztrzWCzuSKWmxI
         eE83RyDPwewfxeDe7JdL2qdVuYMHaFcKFZVennB4fy6F9oJZ6/t6Zo3iM3WQc/AM2RJt
         5JL8fmckie8cYoGg83dWffSXQULRsG5pjiqoC9s44TU+2N/lbQlNi07SdoDxieEHYvYa
         6Jog==
X-Forwarded-Encrypted: i=1; AL+hErHiap8VMDonVFHoFgRpBkTTMQUSw5ZMvdLPWRzpDdM4SFnyqZ/j5rOw4+AzsUuFLRtmCqHJ@lists.linux.dev
X-Gm-Message-State: AB4q+uHYxFlXRSZ8K2RY13nY8EUB3Z/1Z04kUuF0Vxqt3EcjBnNbW3a1
	xg4g96g61ftYw7ZI4gZSB3G1IAtW06T05rTxCFwkhPfGPY/A94Hj2o6X
X-Gm-Gg: AZFdTZfZP3L9dHcdL/yAE6pM/cikuqofVBStbG8Iop/ea59rjWOYGl/I908Pl6W89WU
	pWMNoEm6zHTWubWjuGx4Ccf7bErkUd+yrMmVTGlOltMnvVmEsdCC3qc3t/rf3bl7Hm9jYobuP5G
	5M+nl1mprbdUU8BWJc/n97+2ZdOn6bzewzAQOpFQIHU3BOns3PTrf1dUWMiKNqI+KNEZrh7tdBQ
	vxH2yABqrygscwndMfgxC5IoU7QS6NWUWPZft2LDBu25toH0g0eq9dRNoNoU3ieCKgGWqgUSMxM
	7Amt9cep3Y0xmvDnYQNtnOkbz8nDQxgoA8LLu1p1nUE4qVvtzP2q/lN5HiuUa9CS1ABtPFan3K2
	IFxLKKeg+QM1QittTvhtihdxs05Y4Nr61UG0oQOp9T5tqBFN8ziRoswpEuP4aHWwnfne1xQn8+V
	hW5y+pCI0ZlFzCRCDufKbIk9LVTCQ4khY+9Hm2LV4KiSH2fCbX8Ect4d8qJXyJBv3y5mFUL56c1
	RsSAwYeWiEeRQwXox3AKYyaEVq0yuTbMcIMV/pFBTLjlouOYDdLZFxcSPOsqizANequUEBBxao/
	xo1ppwXL/DFEJ5U9zRmYl5v3f8xjnv7afaBll43KyRm1HhWCYYyMPSHvoWNjLWC+ayz2gkcxMic
	Ba9+CGdcofeYjo9ytPRLfnQ0+Yi2OIA6CLg==
X-Received: by 2002:a17:90a:e707:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b5e05490e2mr2441580a91.5.1796454918224;
        Fri, 04 Dec 2026 23:15:18 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm7548114a91.1.2026.12.04.23.15.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:15:17 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:15:17 +0000
Message-Id: <DNCM4BUCOCJH.31LQ4X8EYDTH9@gmail.com>
Cc: "ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
 <daniel@iogearbox.net>, "andrii@kernel.org" <andrii@kernel.org>,
 "eddyz87@gmail.com" <eddyz87@gmail.com>, "memxor@gmail.com"
 <memxor@gmail.com>, "martin.lau@linux.dev" <martin.lau@linux.dev>,
 "song@kernel.org" <song@kernel.org>, "yonghong.song@linux.dev"
 <yonghong.song@linux.dev>, "jolsa@kernel.org" <jolsa@kernel.org>,
 "emil@etsalapatis.com" <emil@etsalapatis.com>, "ihor.solodrai@linux.dev"
 <ihor.solodrai@linux.dev>, "alan.maguire@oracle.com"
 <alan.maguire@oracle.com>, "acme@kernel.org" <acme@kernel.org>,
 "jose.marchesi@oracle.com" <jose.marchesi@oracle.com>,
 "david.faust@oracle.com" <david.faust@oracle.com>, "nick.alcock@oracle.com"
 <nick.alcock@oracle.com>, "bruce.mcculloch@oracle.com"
 <bruce.mcculloch@oracle.com>, "nathan@kernel.org" <nathan@kernel.org>,
 "nsc@kernel.org" <nsc@kernel.org>, "linux-kbuild@vger.kernel.org"
 <linux-kbuild@vger.kernel.org>, "dwarves@vger.kernel.org"
 <dwarves@vger.kernel.org>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>
Subject: Re: RFC: vmlinux BTF from clang -gbtf, stock lld and a libbpf tool
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Can H. Tartanoglu" <canhtart@protonmail.com>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com>
In-Reply-To: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com>

On Thu Dec 3, 2026 at 6:16 PM UTC, Can H. Tartanoglu wrote:
> Hi,
>
> Alexei asked in llvm/llvm-project#183915 [1][2] for native-vs-pahole

you got feedback before. ignored it and just resent the same wall of text..=
.
what do you expect?
