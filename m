Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320880;
	b=Uu/185kuKrzm3eERepz4EyMvZ6n8vGudJlq2rqsQW/JNIRvm444McDKGKFiXf+36X1hl
	 y2vJBrjGfxnJ00+3UUdfGAMVJE9fsNKKTAZSB+mWkEzJsCilZ0aHXf8UNjgxjfZNCnhTH
	 20xb4WS92J6ZJtOXlzOFQq1srLwcYkoPVyRzHl1aARNK65BQ0TXyNK4PAi3DQ9+E9kUBM
	 QW5Y2ovXPoY+P3pklMe55ZOmVrP1yN8F1yf6IKEoRnAPc5eXAHE5Vs19DZZ/6BBzm41Lq
	 84Hf8uXSaNG+2ttfLOZ7jpXXEKTcseeebpl+XuePZXhAPQbgHyfYhfxQ0J1o9m+2cjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320880;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=s5AotTAmUWiiEzVzdPeKYVERckiRjgdS8sd4v/r7TuM=;
	b=pMQwBkLGUQ3jg6FDjfsijWetTz7P14/z2+R5PMNkn+7S4Zlg5HqqmZ71/LiYEIcHn3A+
	 ZFJVa0TzJ4+3y+Q5f+xMsSLp4CHzl+DDgqsDkF8UUU53kc11FvKnrn23SwJlTxeGrBV9I
	 WgJiGn/IEewOG/tVt5j/JYXo4LSXi8+YfXMzNVeEtmWaOx9RQbkNKz5/YNMSTtdjYqhSu
	 6IIviXRiNZyj4V4klyeFLcu6kMaGflRhg1/aHgI+eEdXxMrAQHxPaUvTXtPfKyuuvuG2a
	 qUOlX9qtGXmmvx9CPg0cizaQ6j3WuBVYohRMyGSmmwXhlSHl8SGaVK2LI2ES+JQsnnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=lzop2f5N;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF6D606A31D;
	Tue, 15 Dec 2026 07:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=lzop2f5N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=s5AotTAmUWiiEzVzdPeKYVERckiRjgdS8sd4v/r7TuM=;
	t=1797320879; x=1798530479; b=lzop2f5N/2aE50Rcv6BgOYSr/IZ/w3XSa+T9JX3VegjRoTr
	qTmeshclcCVUlXSUG2XGWh3H8ydopBcpm4nZ2Qmc5ZvEphkQRrCczFGSEbZQKhrKSTU4RjiC2Nj8K
	8i2a2K1zBA4fp00+qkkBgKdpQ8dDklR+IXRvkwhqgyrQgbLYk5hE5xcErYCkzFO4e1EKfi7xjNxDR
	AHRMoz/Ntwd2+5mnGFKAoI/DJnil91ustzyNKhx5T3h6Pf7ispY4PginoF7sjkP5q4/qoNOCNeHg+
	5bio2JXrsVWx6OS/MyA7R2IYCN+OlAKm7DstQTFiTcSwcJTLxRDNFzkF3xI20aEw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdNGH-00000003BdO-2CDn;
	Tue, 15 Dec 2026 08:47:49 +0100
Message-ID: <8b81891e8b57b9f09a2da754c2ed577f0da86e38.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: mac80211: fix use-after-free in
 ieee80211_rx_h_data()
From: Johannes Berg <johannes@sipsolutions.net>
To: Elkin Cruz <elkin@google.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com
Date: Tue, 15 Dec 2026 08:47:47 +0100
In-Reply-To: <20261214222909.2478813-1-elkin@google.com>
References: <20261125221536.1417085-1-elkin@google.com>
	 <20261214222909.2478813-1-elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Mon, 2026-12-14 at 22:29 +0000, Elkin Cruz wrote:
> Hi Johannes,
>=20
> Friendly ping

FWIW, I consider all pings unfriendly since you can easily know that the
patch is still pending by checking patchwork. Reading your mail and
replying just took time out of whatever little time I have to _actually_
look at patches.

johannes
