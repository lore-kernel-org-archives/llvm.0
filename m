Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287198;
	b=Xlnzq8W4GWFRcpRCl3i+4jp1oIEPf/T2sB0V7fLP8Z3nzEn9mz2pJUncUa2qH1GQ3JUR
	 L/hW3PGpU7DMPVmfsVpn22Irx6MFmW44uCNbjkuL1p2oj3dcy/4/dxJy3fBn7qWtl6lX3
	 REvlWhV0efTG/vaOUsfAvRqBoxC98mr15+uJb51bpVUqKc8x7FWu+Gu7+q6RaQW46VZst
	 SGr27jtYejPQST0qt1PiYXo4rj0ZKL24OROI5VOG6oToVWvNNlFsnzBsWGwx+qkPpMpHl
	 WbvVy88bqkdSeCYl4aaPDRaeeKfIGghvefh7MUrIA99dmiBf0obWUm1J7p01y6nqIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
	b=fCdlpanDNtjEiL2yvQiKro/uoJljGduEj+CC6yO4WvRSX2f5QBlmRy+cYBV8YeNFreyW
	 utQCDA4sUaHAkWkiG49pjpAj52Cs+8ATpGUwgntpRyhr+wpoHoSMtbJwomhpTa+PovCse
	 R++vR2a46nJxY18RSqf4SvzxuopLAekY7B1o8KE+p+NVBHrmorTsgX6Bct5ifA/klkJPb
	 r8n/Idkq7Q5R0XMj4YAlY94BPQCf11X3nVWENsirtWqUcllEsgLJwlMOte4nGvMe7VRXu
	 XHw5cLekCrQ+kWMS1qjOjdg0Yfi+swSsMZpzDa9aqrwmuM1+/MBruJB4jGbnesng9kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XuhEZ3kf;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EED4606A31D
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EED4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XuhEZ3kf
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so75382eec.0
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287197; x=1797891997; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
        b=XuhEZ3kfh4YQaaA6rN4nn2bq1z7mqTvrkFNEkBkeGZ/n/b7EfxpW9sNzWw7ZHST1yk
         DVilUaUzlkSRMIhRzYWdZhIxZpgtZPRYBAkvGD+GHhqcLeNGPYXz7T3g0AL4bmvJX/yD
         zui+dH+JjdQ89BPcrh3fyfR3k8c4+WWa2d+TlvPvhmYe2yiFWeAybCpS41UWk3JQfLTd
         kZyQcmpjzhlCIw7LjeYuYrveAoBGGlpgxsVtUyX/DQ4DD8glF3YHt7Fl0w03FErxPvuD
         TylFVXj4WyaHaaxJTxg2OiDpYKXorYwsIhue/lgC5so5G9cAmVdmfxACVfCxtBw0nVqt
         arDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287197; x=1797891997;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
        b=bi28cuHIvJO2FAEasB7cGW4noZlA4ZSH/vr4NocGt9RyKM1cJcQBg1sJw73fsrSqjt
         aHG0EW5yFwrojB6rZCIQKoXwqUqdDox3ygpS0Nq6hNgFH4AlP2kQ1y4sPlzGaZLLkgwa
         AUSoSSdaXxeMMe6/sWi09AgCJK4yWVtGkEOw/RqwaQKoqTTL1Z3HJVvb4J2VO0gkFEhr
         EL79azFr4/P/t4UwtFbJJxirpa3O7WveGPeSL9sIuIfp8LTrMulJJIBLbg80LzpiI8cA
         B9pi4EtsiZTYrjccNtHg3OaZDWBAH4Tm1dD1iUKHbqN/DJxjgCPB4NJ7ywIZ0LlZKzGV
         SIyg==
X-Forwarded-Encrypted: i=1; AL+hErGuBQfUyOmCU7RyOg31fYRV4jSz8PnXEB5HEcrRraPd2DiYY5AUA5xmXokQWvtlDpDlcjRb@lists.linux.dev
X-Gm-Message-State: AB4q+uFT9RIoHi7Ft1ic+dOb7UYCRiaFLA/9QFUvqJi5dgiDo8oxRQTb
	2o0yFhyuIFQet82hoZVwG3nn4d8zxRRSkrYQlPuuDk7l1MNKnvGeM+CpGI0dMwk1ktUzmGSq1pw
	j6g==
X-Received: from dybsu24.prod.google.com ([2002:a05:7301:6a18:b0:387:16a9:be02])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2323:b0:36a:31b2:8643
 with SMTP id 5a478bee46e88-38a40b90263mr144730eec.38.1797287196902; Mon, 14
 Dec 2026 14:26:36 -0800 (PST)
Date: Mon, 14 Dec 2026 22:26:34 +0000
In-Reply-To: <20261208191342-mutt-send-email-mst@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208191342-mutt-send-email-mst@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222634.2471727-1-elkin@google.com>
Subject: Re: [PATCH] virtio_pci: clear vqs[] on error in vp_find_vqs_{msix,intx}()
From: Elkin Cruz <elkin@google.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, 
	"=?UTF-8?q?Eugenio=20P=C3=A9rez?=" <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	virtualization@lists.linux.dev, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-09, Michael S. Tsirkin wrote:
> If a find vqs call fails, no guarantees are made on the contents
> of the vqs array. Just fix virtio can (which is very new)
> instead of this mess in core, please.

Fair enough, please drop this patch. I will send a fix directly for
virtio_can to clear priv->vqs on virtio_find_vqs() failure instead.

Thanks,
Elkin
