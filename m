Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288123;
	b=EuPawhIvE0cdHYscHFKc5z+wIrUzIt9dGmcAur3kNTS7lOWRY+l7cHhDtu7WAv0MzTAZ
	 niElOx81Oa9mrktbYiZYD8U0wiFy89+wiWc4wxlLtppCX8WEcQT9T+w+pwFkIe/Wiar6m
	 l6PLCkBUMHQRZu4um886SgndlePaVhGjkxVDtivlFHiBV+5bYw8XewxIaOyObVcnc0Jor
	 Sbd9DK1iAbHejJM+cUkFvR1aPUeWRQzLSOIALPHRqQldjjVVuJxShqdSc9i6+Hoe/YNqG
	 Ch4Khkf2SB0LmSdC0QQSp8y7ySArqkgbJ6YXh8P4cIm83fOJdVPjJXf3W80RzJ+APDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
	b=afWtUDf1xBnm70CAEyH9zTu/MLtOBqT3ODrmYk3Vws/6NJ20fy3T1EPy+9piMuQoZ5qt
	 4pOuggg2Qu6EJmzXLiMlnrROD/1pFq10HQU+4XGgj1x1y2JdSoH5/XZ/kbst7vrGMQvYQ
	 As9KYeMdPk2p5HmpBW53Y2d45RrQKKavtCchAL1InTDhAE3cS1euEhauE0k9SAnByxZJI
	 KPPQWl35zelZkv9Q6nQM4ZUDx4W6LIBWXWOE8wV0miEBRgE8/nn0Rs4y6+CZ7ZSNhtuCL
	 h91S7ZGjtYG03x6qzv2qVhEaKtn6k9NDKgN9BDPUgpruORb56hZWzli3Qx5I5jKXG1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PRDSYwZM;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E97606A31D
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PRDSYwZM
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3be03de8so156990eec.1
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288122; x=1797892922; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
        b=PRDSYwZM1X3N8G6aoSz6+g0clzvQemjIHdi/9IFLBVgSvcwL07c3hpvgeD3silycTr
         UmTmKP31JSC05kwPYOvK9YP7RgjHLlBfrUIoH9NU6VH404Yu7AsaHMx7XKU2CPYlN4bR
         ciGGG5IFVNiBfS0Yn2fL0R7lPt4A/oCjiKev9GtYLIPj+TKOKHUfKaHoL5DCkFXq6xIf
         OS2ukqgmUvZj8I+CmfdTU1FQnEubH4Rhlw2/rt+YcVRikGDCGXlWhXyB/xNksuF5wxVB
         WFlnQyNvzNL+HLtM0UnMNXHAdEz1EVLToptrN2EicBFqAz1NsxZu6ZO7fhxB7jm4Ss5X
         Q78g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288122; x=1797892922;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
        b=ryRuHffSLZnSnS94TIa/oAXlbR+Fzdx113dHF1zQyO4ZFYfa2Zb+4qv30Oarg/3SCx
         Wue84hRuE6a+vMLqeZazRxBj5wILkZaw6QRpsd+i47d2Mh3zkUlYlQLPoBuVOFqJqgU4
         9D7BouxEaPFHunaQgoA2u95sKi4ecras+jOR/By2bisVL1w4SPCmJ/PynACvJj3mprPM
         qFe1aY+C8k1SiHP89Ef4EhMvinHEP0C7e06L60RgQ0+XUYRyc0o0OIi5udyfjnvMTjJO
         tJpccuRC1zEUSuVaPH6KZ33pDXiR1g7HjajFyESFO2/hRKKaP8X1064KZS+b46V/Nd2G
         4lbw==
X-Forwarded-Encrypted: i=1; AL+hErHk9qa/UhSlLtTWIR8PXwYOy3vyw85903WYMt9Hl5IOLWoOo+3qnekluZQuKJq/ANs/JRES@lists.linux.dev
X-Gm-Message-State: AB4q+uENdxhOmvDho3RT2lm94NyuGva8b5HsGhax4iG6KQXqvw7Bmypb
	qZFggo15DO/7RWAeoHNek90q9sHNQ5CRdcrq6IkfhVqw8dJWDf/Niq0iSuLK5giXTttXA/SE5nD
	eeg==
X-Received: from dlbvg13.prod.google.com ([2002:a05:7022:7f0d:b0:1b5:9ce:e6d5])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7315:b0:381:c532:3d88
 with SMTP id 5a478bee46e88-389fc95358emr10614875eec.23.1797288121906; Mon, 14
 Dec 2026 14:42:01 -0800 (PST)
Date: Mon, 14 Dec 2026 22:41:57 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214224159.2498481-1-elkin@google.com>
Subject: [PATCH v3 0/2] usb: chipidea: udc: fix enqueue error cleanup and
 deduplicate TD freeing
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v3:
- Patch 1/2: restore hw_ep_flush() on hw_ep_prime() failure before err_unmap (without resetting TD_TERMINATE), per Xu Yang and Sashiko review.
- Rebased onto next-20261214.

v1: https://lore.kernel.org/r/20261125222212.1434148-1-elkin@google.com
v2: https://lore.kernel.org/r/20261208231741.1857255-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  usb: chipidea: udc: clean up bounce buffer and DMA mapping on enqueue
    error
  usb: chipidea: udc: factor out free_req_tds() helper

 drivers/usb/chipidea/udc.c | 52 ++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

