Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958620;
	b=lxQxSIcZMtuIXuKBjxlgaFcZBB++mcKlE3T+yapsPkd5Y79TYmZDXs6GmcRiL2b+n4Nu
	 B2I7gc6i/sLPknWGT+e7TphI79ap9vwKhMIIUa2BF/PFiNNhOOC5dAI7qth966wRyuHHG
	 RH5XNkpNZW4XDJuo2ju84KrIMvfZQ9VaBclUAOmZRqtZXVOOrR0kHP6JflBGtXJFeSJbR
	 2KBzGN5IANkl3hpKD1tlbntIL/4i9yGOaLBfSm4Hxou9QJMiFA7/2BVkk/B/FG9dVxY2l
	 kNEkec822ZG4J7FIX+2uMOZKwiO2zM09V6V8LdMox6k5R+526C6UaOUIcEVQdgpVvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958620;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=C9uKug8YsY30/c5qBqeGoAtr4CvhC/JE1jKAM7+Zj54=;
	b=yzlYSUG7gEmAC1BDJko5Be2VfcIh5uYsGPas5cJkA0ZsnoZ+2JCfoQVlb/n7ah4OjkCB
	 2kTLtKJX+wNkf/UQqfGP5fCil1lc1LdIdumKoZFkmJLnJG7gg+H5oIVui4jj7EKLYaQTX
	 XuOlO9xkXSY6zAqp1PgVYRi3mJFQs4P91o18Xgn1r7XxgADIUv4b+3A73cvmSPfWNeqoS
	 JRLgIjNZUcgFNVUTjccagUeQTbTJuozAZ8NRXs2ABYuzJLZX/htWBgHO2hriy4qmOIXDm
	 BlI51UNGE2mvitR7vEMBqa1ZlEIdB8KrU1Zk3aFw80y+Mq/xXXe6WrqscwxB9I50X3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=VW95Pvu3;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FCA606A31C
	for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 13:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FCA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=VW95Pvu3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1795958618; x=1796217818;
	bh=C9uKug8YsY30/c5qBqeGoAtr4CvhC/JE1jKAM7+Zj54=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VW95Pvu34lYs41Qtu/TC7PbjpHgeEmydqb5t0c8mRPl9NN68V/zWYCIk35f5/903a
	 M5Z6T88NM4UUcbhmfUnCTUf+MHnY1gm9vAImxtM8HIvYrj+FWhUJbNZkgGEjfULNjD
	 EORSF3Pt+uMZcNGqu8GXbE49jd3vJcisx1/VJFjT444IGwoLyI7dg8juPUkVUqpoiX
	 8APOT55Am9qCYae6NSLapaszSr70aG7r1hlaBvsM5EZZsKvuU1vmW7aswYkS34fcjY
	 GlEJzDntU01iajGGybcZmh+mt9BvEbuiqnsV0RGEdsy0qAX9QeP06qbthsEr/SLMRz
	 /OHU+1PHWSBGg==
Date: Sun, 29 Nov 2026 13:23:33 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Haruka Amakawa <macchacat@pm.me>
Cc: Breno Leitao <leitao@debian.org>, Andreas Hindborg <a.hindborg@kernel.org>, Slawomir Stepien <sst@poczta.fm>, William Chuang <founder@logarcheon.com>, Roy <rongh7426@gmail.com>, linux-fsdevel@vger.kernel.org, linux-usb@vger.kernel.org, target-devel@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+8c0a48f6c8357c9da819@syzkaller.appspotmail.com, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev
Subject: Re: [PATCH RFC v3] configfs: don't lock the root inode in configfs_depend_item_unlocked()
Message-ID: <DC84RzKfckmiafrYLvhq6tSVs-mKwIhzAS9cXzOen2z8rhHvJpbvahq-at76-v5QFhi06nfrxQzO6sXhlK4YLR9WoNNPLD9pgcvD7su_1Kw=@pm.me>
In-Reply-To: <2026112946-curing-bankroll-840b@gregkh>
References: <20261129-configfs-depend-root-lock-v3-1-82417fbbaba0@pm.me> <2026112946-curing-bankroll-840b@gregkh>
Feedback-ID: 234364414:user:proton
X-Pm-Message-ID: 9a96a2dffdac75582792dab0008c64cc24334b97
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:18 PM Greg Kroah-Hartman <gregkh@linuxfoundation=
.org> wrote:
> Please please slow down, there is no rush.  At the least, wait 24 hours
> between patches, usually longer, especially for stuff like RFC ones...

Understood, sorry for the churn (and to the LLVM folks for the stray
Cc). I'll wait for review on this version before sending anything else.
