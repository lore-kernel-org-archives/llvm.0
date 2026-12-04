Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349453;
	b=tJ6zFto0lW8r3KuLYk2UWtiWKNDwTOSwuwo77aUZiH8bvbAshRP1QHHd6UjUHdW+Na9p
	 AsYN/eBGrt+vGhmYOiGpe3zjZqtU+KD7/ikFjHVT6U0WN1YN2jedL1u90vgIhJp3B0E4C
	 A4WiEZBqTAx9q10RSWbom1OvVgc92K2y8I7tTy+NgXHYpnnCe05yYpG7Xh49ApL4hwlnq
	 EFbb6Gw4rV61WaFrBuWE1g+svfmIBfLNE1uaGji7ZQnra5N6csOsdXGWT1XiB2b1JdRNR
	 607GbaYolpi575zY+K+H+Skgm39fpMJsGILepw6Yd+bA83jvIKU6h23v+qvbX6J4swA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349453;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=PUgXtkNsIEZu/0R/2jJj+ZLz83JMj9p4HIlJOo1jBp4=;
	b=3+P8lEn7Y6PkI6JbgFO++bjN7SVvTTQamXII6U+8J78cheadztlU7MRD5fDfyqUQN9T7
	 EFUngrBEbcgX3VYE6sbI4ShEn0f1/L/KPQyJbxf8qJeY7B1z6HqIngmHs4UtPrWJSFEyX
	 nh1tiqJg0bVPnIuNXEbTI09u6Bae5Un6f1k5b7BqMGzyDZnqytogjl+ZiyC4gSc203xVy
	 geus8b2VwbAQqQw9dnffBOf13zDcvMT7/GpRgkPYBinuiqTfPY6glreOY1rBtSfst+j/q
	 RtlCXg7T4xEaaViJnmJkGidzHMsjZzbYqLre82tBK7vVj/eX70m1rFZ4eWcWe8BAQDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=aRdpiZn3;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40C4606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 01:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=aRdpiZn3
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0BAC9227;
	Fri,  4 Dec 2026 02:54:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796349288;
	bh=JAejbCbRwM/GZCAJxr+xm/NB2l72Qr1KrEOwBbimnYU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=aRdpiZn3ET/tawHJW82Lf7CRErpBeREeCH/ZNXUhhRSI3XkuQNk00kfp/Lhpng3ab
	 +QWePWcQoryo14a5183NpWuaWT3SuZDQTyKCnW2qAUPGAFpaCDvb3/81w/uJYZC92q
	 O+ijUok7XCUvONOz41UJ4CUwl7+54y29Y0+VseHc=
Date: Fri, 4 Dec 2026 10:57:23 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ian Rogers <irogers@google.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Keke Li <keke.li@amlogic.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Subject: Re: [PATCH 1/5] media: amlogic: c3-isp: Set .owner = THIS_MODULE in
 v4l2_file_operations
Message-ID: <20261204015723.GA613470@killaraus.ideasonboard.com>
References: <20261203171549.438355-1-irogers@google.com>
 <20261203171549.438355-2-irogers@google.com>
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
Content-Disposition: inline
In-Reply-To: <20261203171549.438355-2-irogers@google.com>

On Thu, Dec 03, 2026 at 09:15:43AM -0800, Ian Rogers wrote:
> video_register_device() passes vdev->fops->owner to
> __video_register_device(), which sets vdev->cdev->owner = owner so
> chrdev_open() pins the V4L2 driver module while the device node is open.
> When .owner is omitted in a const struct v4l2_file_operations,
> vdev->cdev->owner is NULL and the driver module is not reference counted
> on open().
> 
> Set .owner = THIS_MODULE in isp_cap_v4l2_fops, isp_params_v4l2_fops, and
> isp_stats_v4l2_fops, found with Clang's require_explicit_initialization
> attribute.

This sounds like a game of whack-a-mole. A better solution would be to
improve the API to make this error impossible in the first place. I'll
send an RFC.

> Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>  drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c | 1 +
>  drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  | 1 +
>  drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c   | 1 +
>  3 files changed, 3 insertions(+)
> 
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> index 11d85f5342f0..da0506548d34 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> @@ -502,6 +502,7 @@ static const struct v4l2_file_operations isp_cap_v4l2_fops = {
>  	.poll = vb2_fop_poll,
>  	.unlocked_ioctl = video_ioctl2,
>  	.mmap = vb2_fop_mmap,
> +	.owner = THIS_MODULE,
>  };
>  
>  static int c3_isp_cap_link_validate(struct media_link *link)
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> index ae0777a20bda..686f22c99d69 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> @@ -764,6 +764,7 @@ static const struct v4l2_file_operations isp_params_v4l2_fops = {
>  	.poll = vb2_fop_poll,
>  	.unlocked_ioctl = video_ioctl2,
>  	.mmap = vb2_fop_mmap,
> +	.owner = THIS_MODULE,
>  };
>  
>  static int c3_isp_params_vb2_queue_setup(struct vb2_queue *q,
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> index 8a5d7e1a30c9..888a4a6434e8 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> @@ -140,6 +140,7 @@ static const struct v4l2_file_operations isp_stats_v4l2_fops = {
>  	.poll = vb2_fop_poll,
>  	.unlocked_ioctl = video_ioctl2,
>  	.mmap = vb2_fop_mmap,
> +	.owner = THIS_MODULE,
>  };
>  
>  static int c3_isp_stats_vb2_queue_setup(struct vb2_queue *q,

-- 
Regards,

Laurent Pinchart
