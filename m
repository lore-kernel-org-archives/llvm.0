Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638724;
	b=CfqHBNw05PGfdotGWlzpWgTpO3nLMZo9qlr+qi8uQUkS8OQriKvVEnIt97++UjYssDP2
	 WqhTVG++kifgh+0i9vTjVo7ZqCOLEm3ki2/+fwUP1N9KVx1Vos6OHmrm/qAfNsWa+vA9R
	 xhwy55eGEpIGYQriPMP/latn8ErAm34m+3CPVBMPrRn8On0pxp076n2Y+zDs251tT4+mR
	 lsmGFIZoc8ZIKH5M0n2aRqkeIA9wC5XGQExYRFuzHLKNdXwod7fNfMnz8s/aKaYbUey3f
	 TM/dgX33S1keBOgS+xfeFeF+Gsqc1xCVizsttOvCM92chiJWe8RP+g9+HxO28CzJZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638724;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WIIw1WvsQFccpxY3T3Hs9P50/pvSsoyQtMw8CBJlxOo=;
	b=Wd2oPlPWhRkI/U0tis80SEE/D3Vj8qf10iJXB8lG8kpanYb/+voM0sUXVFa+TyqdBrm/
	 5RFZgTm2iV0dojjfWfdLsz66MygpcWJlZFyx646/XBZdrw5We5NCM1L6uIfpVN3ZuyrNH
	 JuyA/Ea3bJ1Mwr4ENWp/BtC35EQ3OSmK6lqYcX/JjPWv71oVfx/NSLfhmdSzyrCsZ3J1X
	 Kly1tM6S6OZ84A3aClK4XQz4QPwO+3YiqGuHVtgDqEyENxyH5FbMg3U1nYO2Pm1JrvWy5
	 hW7OLHyV9SNV+Bi/9D42sRsMJm6RoDVfTmACd1M6dg2zxL0GpHpvBcbqUUk3DsRahLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Otamo69H;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4F9606A31D
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 10:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Otamo69H
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0ABAE1A19B6;
	Mon,  7 Dec 2026 10:18:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C9A4F602E2;
	Mon,  7 Dec 2026 10:18:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4DC9011EA1C8E;
	Mon, 07 Dec 2026 11:18:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796638721; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=WIIw1WvsQFccpxY3T3Hs9P50/pvSsoyQtMw8CBJlxOo=;
	b=Otamo69Hw1370Gj7ajduC1aNa5XfVu6E/o+0JNfTVk7hcb7Q0zSVDtJgNuKKf7UpSU8mKn
	a+C1LOQjA75xm6Ue+u3t5tZtRDGYQu5zv8fMQNNZkbcZ9lyRcdPO/temhpd+4EDyPdynSr
	PWVRJ5pYtlOYfj3pjcXHUB1XHmO1UC6iHXVSoMAd3SH7E3/45OhKhc8+AUNC/y6pXvYIoS
	4s26HTvi9FlKFKCUf8g7RcAFWzphRQTKxSn8CYDpo430G8bEUhwjC9lGtYVmlw7rVWIIxx
	Ot/cw2TytvokNgcBAi+ojzJeTt6NGLXK3RP8JEjB7UQvB16Zk7bfEkDnhWZYKw==
Message-ID: <036b8e24-8183-4830-87f4-45ba1c54e194@bootlin.com>
Date: Mon, 7 Dec 2026 11:18:36 +0100
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next v2] net: pse-pd: pd692x0: Return
 FW_UPLOAD_ERR_RW_ERROR on I2C send failure
To: Ian Rogers <irogers@google.com>, Oleksij Rempel
 <o.rempel@pengutronix.de>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
References: <20261204211837.4039719-1-irogers@google.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261204211837.4039719-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/4/26 22:18, Ian Rogers wrote:
> pd692x0_fw_reset() and pd692x0_fw_write() both return enum fw_upload_err,
> but return the raw negative errno from i2c_master_send() on two error
> paths (sending "RST" and sending 'P'), unlike the other I2C error paths
> in the same functions which return FW_UPLOAD_ERR_RW_ERROR.
> 
> Return FW_UPLOAD_ERR_RW_ERROR on both paths so the firmware upload core
> receives a valid enum fw_upload_err and reports "read-write-error"
> instead of logging an invalid error code and reporting "unknown-error".
> 
> Found with Clang's -Wimplicit-int-enum-cast on an x86_64 allyesconfig
> build and confirmed by reading both functions; Gemini helped audit the
> warning and draft the patch. The issue was not triggered at runtime and
> the patch is compile-tested only (LLVM=1 W=1 -Werror) because PD692x0
> hardware is not available.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

