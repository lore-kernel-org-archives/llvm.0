Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372444;
	b=MyZsj8xsqmhfgZCsq32D4/chFQBWG2jUglwC1Ra9F4pEWSbc8rqy85ossXbEiKe5fZGM
	 s/bSQ/h6KDgcceBBOP2pP8STSarurZDwwBpa2ajNuUxYhitBXDRb56ujDGKKwE3LPKrWI
	 h5ib3QYj7N+Q7XtBQgjlBxs3T3zcLooFOAnWXH+RLTvPAumbdW54Bes1bZsMNrQfX6BM3
	 C+9Bfj4z3qrAGfvbhWG0dJ7CUdVxQ6WiaY9L0w330smpWe/z0nE8PnO2UeKCwZHJEFVaK
	 HTGJsBVShBDLlSA6pKDHBfA8abSDD3BuSC/xbneU7qGlUbcyxjGxhDhr1FTBVGUkSdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372444;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=88L2oxKBybm+VVreT/LqteV2EeLfS9P3T6rnbz1S9SA=;
	b=b5nbxPujjYRUdvHdVDIgPyyNkeyKUPhV0CJfS/jzMFfaJ/0EY7RELa8ErQiQPsl8Qt3F
	 sHQp0l/yna3z35QzfnCzpWrvOxWOSaNo/TzzFTqAyRRw9a/FqYr2hRcx9n/HT8jHJwB1l
	 Fmmxw9P5Ysxc3NuK/FK657i62UDKiPx8IQTkU5naqBaIS1IKLoOP5AUZBNliHQkHWdKOz
	 dD0NUWHcirfgt37uINWMlvPP0nq9QIq3KwvL/V4Bf/bqHq5BYIGIpiYcsUAmcDe58ceS9
	 QT3hkmi+fwgo7yys9b9uNSpmympqLBwCpkQdr6GIGNzEbZIuUK1PuQZuW9b7r9W4rbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=FI2sSLcl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05551606A32C
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 08:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05551606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=FI2sSLcl
ARC-Seal: i=1; a=rsa-sha256; t=1796372438; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Tw3IppATTvDcqo99yuURKNMaONcrH4yK2zuGPe+qs50Ka4pxhRWso4VfwV1gkK0wpuWzl04IryzM6+iVtPPIk/2mAyoVUfJ4Gm5UWbYLkC0AVoRKvyUdPpAbLnZAaB0A76hHB7NDxpoQoUD3GicBOO+FKOeOXPufSSC3lT6cjnI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796372438; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=88L2oxKBybm+VVreT/LqteV2EeLfS9P3T6rnbz1S9SA=; 
	b=Pd0rmZBlvTKNiaceOq70osaB/ox2kVZVUGKJMoezeAB7LtDPHHQW/Ey4HHVh3FUnhj8XswSurlaeD4oq0W2MmUFRboj9rpQzPS/u5cFRcHYwBcKM0FF+ODplEUWtlj9HyQOyueSw/Ufk57X/1wuV8JRlTPLC6cswcoSqGy3c3CU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=FI2sSLclPmxlfrzyK8YQBM89vpT7bx7O0YrdQOT1cj9OWQzixkWh+OIlpCg1O/FcFwVPHwctwmCIpllnPBNNSLS2E4rnUEUYm68Cqlx1GKUqJtXEVvIwjuxmrqY8CTblWMHT4Ohy7ujle0Zaoh4oalNa8I0A8es/SwGaJvcaPgw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=88L2oxKBybm+VVreT/LqteV2EeLfS9P3T6rnbz1S9SA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796372436184690.3020930560095;
	Fri, 4 Dec 2026 00:20:36 -0800 (PST)
Message-ID: <0ff0951f-291f-4a82-a5e8-a085c74f84ff@collabora.com>
Date: Fri, 4 Dec 2026 09:20:31 +0100
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] media: rockchip: rkcif: Set .owner = THIS_MODULE in
 v4l2_file_operations
To: Ian Rogers <irogers@google.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mehdi Djait <mehdi.djait@linux.intel.com>, Heiko Stuebner <heiko@sntech.de>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Gerald Loacker <gerald.loacker@wolfvision.net>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
References: <20261203171549.438355-1-irogers@google.com>
 <20261203171549.438355-3-irogers@google.com>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261203171549.438355-3-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

Hi Ian,

Thanks for your patch!

On 12/3/26 18:15, Ian Rogers wrote:
> video_register_device() passes vdev->fops->owner to
> __video_register_device(), which sets vdev->cdev->owner = owner so
> chrdev_open() pins the V4L2 driver module while the device node is open.
> When .owner is omitted in a const struct v4l2_file_operations,
> vdev->cdev->owner is NULL and the driver module is not reference counted
> on open().
> 
> Set .owner = THIS_MODULE in rkcif_stream_file_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 501802e2ad51 ("media: rockchip: rkcif: add abstraction for dma blocks")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Michael Riesch <michael.riesch@collabora.com>

Best regards,
Michael

> ---
>  drivers/media/platform/rockchip/rkcif/rkcif-stream.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
> index 3130d420ad55..329c38d284f1 100644
> --- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
> +++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
> @@ -506,6 +506,7 @@ static const struct v4l2_file_operations rkcif_stream_file_ops = {
>  	.unlocked_ioctl = video_ioctl2,
>  	.poll = vb2_fop_poll,
>  	.mmap = vb2_fop_mmap,
> +	.owner = THIS_MODULE,
>  };
>  
>  static int rkcif_stream_init_vb2_queue(struct vb2_queue *q,

