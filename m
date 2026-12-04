Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348682;
	b=k2BAQELfy/8VPw+XXmjfa2BLaTteMHjOSPCJBdLBI7dkTWWj5GyYP95SQlYs5mJtmHCZ
	 I+Jdt5++SLJ8GVOHw3yAmteekGa7WW/qpKSS4pNTdRWlCO7DpF0cNeaEF62Gwm0DGcE1Q
	 90/YcQPbqR1eJ5yH/4nHTIyHPeuSLt8aQZ9iS4pahAcfVECWXeUSO0JTdHRszOGQUmby7
	 5mR7WyeEB69+unmA0lqjIWeXmLLrP60D2x8u2dIJ0a+Hxh0kwjlzph4kYtjBODEZGOhP1
	 bPRdkg98/2vqqLnV/2s5kWCFHTNXgi/jUpLMB9rsnQARPsb0Lhb54Z9xPBLSvWcYRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
	b=xmsoDH7QIkVUtNVnkDzkLVqlNaDw3ni/aLtOcdl0Wx/tDy7jTgx5yDq3V9nbp4EyGoYa
	 REehJ3SGD6nmvQUTm4R4Ds+BnSkg74hfQqfHf/KcjcoA7cPnrs8n9mMeBjPa1CUCExyBw
	 r5gBF3UGgqysZ/yljRXG7hm9ibM/Pwtio/+LADeyWUH+LCTBkXT0RNfz3Rg8rOBy9TR2W
	 gK+MIaOnRvrFI4cN2NVC2349sU2/A+B+U0IiAJrEzhj0GCgg0znlNhH7c1ZLq0Idf5Rsi
	 TRqIdnnOOhscYbZc4s3AFmjA81+Jqcx84RCcH0I3tsrux9JNvus6UHFR4UOvLF/6hKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cAKPKzwV;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EF8606A32F
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 01:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EF8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cAKPKzwV
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so893541eec.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 17:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796348681; x=1796953481; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
        b=cAKPKzwVqxf6fALrKaY+HP3zE3xWSsR/fw5QspU6xcdDsY8z1BV4IVlHD6q6IjytKj
         9Vahc85P/tHzQWc434e7FuKnIDlDjxjF4cjEZoUCHhAv5B6T4loWjp+ad5Osof7OhnkM
         KgQ7Pua+Fw1gI7IcnlwayMvS0mVwBHZC/JMkNCduhU1BW1lndW4E9fkL0UE6fJXCyhbN
         WbPH7txPIcS58Ufp4+8mitf1MztUAmfJ0kXbFChgxi8SvQ8HAimvmQdisHdti44Qljlr
         YpdrAHD6vCeVd03/vyRJWLW/FimeAROSaxKbipolQ3guTjk7YEBoHZ0rnf81SrWBQOQG
         dttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348681; x=1796953481;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
        b=vrd2gqfZGqFkUwKHe6CqTn9lfkvW5MfjIxI11Gbfb6HLK433FsOXwEZ1IFsCCBTm0U
         hoaG/az7NxA1olN1iXJwv2ijB0iDWOtLaRYG2LMh4r7F0gO4OYS+GJWKhtNph/MjBb9h
         CIqCTX0skRz8sSurX35roR7xrC2rc6Xcnu9S5iEpDCQU9I5ZPDTt2UU3p7K/xJrKnuDm
         i6uAkqzgSeDiNbIxbyFspvh9KbksxOnAUbcNlkJEzHULqIKx/evx/dz7AKTpnln+U3mi
         4UVCj3xZpb2vJ8TrSZfmvFFkVGEovsKzEpRK7/MMAjGAOOvJo2jiIW6XpVp+ltSULrn/
         hh1g==
X-Forwarded-Encrypted: i=1; AL+hErGAd7G89RWE4Zu7yu/I8G0QHYkmz+9HcRwdsvSx9g4gTITaefLAhot8i94/3MIEqbcesw7W@lists.linux.dev
X-Gm-Message-State: APuU4Z8kefggn9KQefsy7gfzYPXFlrz6UVPaxG0VvYPHOtHpXIh6YRMG
	MdecIqTHyFo0k4mGmMlF6EN9TUyAC7/c7j3czTTR0S4/SHBiFNJNWf7Rel8BMxeC7KyZJKRPLp4
	4HQ==
X-Received: from dyckg8.prod.google.com ([2002:a05:7301:d188:b0:383:15bf:9a20])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8a:b0:386:c724:cc68
 with SMTP id 5a478bee46e88-38751fc4e22mr678780eec.2.1796348680742; Thu, 03
 Dec 2026 17:44:40 -0800 (PST)
Date: Fri,  4 Dec 2026 01:44:14 +0000
In-Reply-To: <179573157826.3135.7446124224703168884@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <179573157826.3135.7446124224703168884@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204014414.938480-1-elkin@google.com>
Subject: Re: [PATCH net] nfp: fix use-after-free in nfp_ccm_mbox_skb_return()
From: Elkin Cruz <elkin@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Simon Horman <horms@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, oss-drivers@corigine.com, netdev@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, irogers@google.com, 
	stable@vger.kernel.org, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-11-26, netdev-bot+sashiko@kernel.org wrote:
> - [Critical] The patch is incomplete.

Yes Claude (sashiko), you are correct. Gemini confirms this is as a real
pre-existing double-free (since d3e4dfe060cc).

I will respin as a 2-patch [PATCH net v2 0/2] series fixing both the
use-after-free in nfp_ccm_mbox_skb_return() and the double-free in the
timeout path. That way we get rid off two bugs in one hit :).

Thanks,
Elkin

pw-bot: cr
