Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775328;
	b=33NfdXECN/wpjNczCifKsSRdUUIayewTFlVBsuNLy7CJffmnWRPV77e0MsRadnGRdKIF
	 +Hqn/Qvjp1eE6dleVPq5+lKJdj5hqo9F/nBUAM8zneJLDySkrAN3HLdGgXQbY2u4ANVqQ
	 fzWC/EZbhOiAw+AK31RLNIIfFY9os9kIjLlIGKuUb0ROK2RnGf1ewJHinxe7bun0cTKyP
	 /4YNOuzSjHKkr4uj2uesGl4X/OmOqmBHriHsY1KQpesToNDe58oD428hCon8ChQLWinAD
	 nmEVqGIKFK9WmxnFSzTtaiMX9uWVTsQ15xugfuffdYZYN0gVmtVX2qIKWdDx7otXbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775328;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
	b=SfRkXjlebBCIEwUONeI+QLo//VFM/FX9YMJycM4yI8OommHQQuYOID31X272hX9SH1K2
	 CFmSFuI6p8ODxJqGLx6wNc7vMRm/nRxNsOp5lZZyOSabGb+UXOJ7xHyjE8tJD6mHJTAaq
	 PYGlKSYMFnp3wmvfppHxbKRF/d+c90Iqkr+CdAPlzc/gJR91Y2fUfm/8ixTrDDLXYHJCQ
	 qOCMAn1WCrb5WGheeAlJUUii4VY9r8EqngQ9BSmUT+MuWK8QJSPDMSI0A91PDxoUvef4T
	 nE5x6xUJeDU5zgln7HRgnKNtm8Jqu7C1Ut2B0RnxwaZPsduBlzSFWU+//CrEq4k3/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K6h6jNwC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC25606A31D
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 00:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K6h6jNwC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796775327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
	b=K6h6jNwCdX3/FGZUhwJj/LryibbEUBQY2/gC645hGvMcAKPhTODsBh9fRvlHs/dCuB5rlA
	ecW1da3mH6IshvBg9oT5rbHe1jo1fR1Fff4fQDHmuFg+mVhHIohevR+AQH1R/XGVXMcApf
	6bZ7HtMm7uZ3rcA5knUZ8jIe3+Am8WE=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-12-I5Xuf_DWPeuSqdN4ibBwxw-1; Wed, 9 Dec 2026 00:15:25 +0000
X-MC-Unique: I5Xuf_DWPeuSqdN4ibBwxw-1
X-Mimecast-MFC-AGG-ID: I5Xuf_DWPeuSqdN4ibBwxw_1796775324
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso542505e9.2
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 16:15:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775324; x=1797380124;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
        b=gnk0JlG9kZXy4jNvThEG4+5dmdKlndo4zNbXrYAI52JrjrfcTCrXUZKUGcqxrn2Pn7
         3IDVfS4jCboUugb6mZK8OpR7upuyf4wziHkFQ27I/7FyH7QntT9dX1qEMwNCY5JtBmuo
         rggkPhw773Oo2+KUmcm7v780jlqbIIWADLp9SRGjfMGtl5y6HYA3+OvxkLw0epEeRJf8
         oHosGRCYbX5biXgEM9qh38vm4ys5nGVquAukrHteYGv8vgp/DWUL5rkfanfDdSg+sD+H
         GuCRW0M1XkxpF5cCvE3UZfA6v7atYY8Juj9VDUlhQR89uzFaqBUvbJGn67KGQRpKPCWI
         3+Qw==
X-Forwarded-Encrypted: i=1; AL+hErFKP4bpyVJpdOTnitQULeWJaZZvDjdANES+3dO1M5rvMvYSguI//5tKUOnX0yRcNdvVcxy7@lists.linux.dev
X-Gm-Message-State: APuU4Z/etB9rRXTru/kM2EpsxY8aGzsnyZXF2hqm+SBpvCfhhQf3w8yN
	C56fC9K8Ncpwvvd08eCve54YWmJzxfJwX2RezXyKyWgoLEnajVegA7usq0OynX/Fl2Py5K3sVCO
	kZNnYJscy/BYhW2CTY53XkXPNF9dS9ePN0cSfnyuJgKhg06e771FksM0=
X-Gm-Gg: AZFdTZdumXLXhejjMb4Ew2aLNxMbn4kbPClpm0GB6jc8relISnKffwJGo0ANKFibQMp
	7ig2ZvEPy8CJobFY0YULm0wWwnriuekA0vi1mYN6MEl1rAxjBkh2w9L66zcU1LDVmnz8ojcKslO
	W+NnHqaxlbONlxzJ2mdCneGrfyzy+SvXr/P7ZdCnSVzHppOM0YLYfLVdW+hk3JLDZ+VNX250Wp7
	iGGsfef4Oolw6JKVr3jLA6y0tLKq3jFFLIAsTc4koSRqd1iW2+1vNC9d5RXZab2ziVAqOIo53YE
	7JvZwOrAhH0WUgxYMyEhsdP4sc9JwKvK3UbljqU3u5EEe3wL2ANLA1NpGxKIE7CFtwTz+Edpjw+
	q65+kIAuVMDlFUgVe42vte7RwUViKD0hccrmK6CrY
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr22004935e9.24.1796775323996;
        Tue, 08 Dec 2026 16:15:23 -0800 (PST)
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr22004425e9.24.1796775323495;
        Tue, 08 Dec 2026 16:15:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm116765195e9.9.2026.12.08.16.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:15:22 -0800 (PST)
Date: Tue, 8 Dec 2026 19:15:20 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Elkin Cruz <elkin@google.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev, llvm@lists.linux.dev,
	irogers@google.com, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] virtio_pci: clear vqs[] on error in
 vp_find_vqs_{msix,intx}()
Message-ID: <20261208191342-mutt-send-email-mst@kernel.org>
References: <20261208234408.1910503-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208234408.1910503-1-elkin@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jC5IA41KZs3NCBvjJYaK1qGWSk-s9dfCGhu15SGR55w_1796775324
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 11:44:08PM +0000, Elkin Cruz wrote:
> vp_find_vqs_msix() and vp_find_vqs_intx() write the return value of
> vp_find_one_vq_msix() and vp_setup_vq() directly into caller-supplied
> vqs[i], and on failure call vp_del_vqs(vdev) without clearing either the
> ERR_PTR() stored in vqs[i] or the freed struct virtqueue pointers in
> vqs[0..i-1].
> 
> Virtio drivers that tear down virtqueues across freeze/restore (such as
> virtio_can in drivers/net/can/virtio_can.c, or virtio_transport prior
> to commit 2a24ba1694f1 ("vsock/virtio: clear vqs[] to avoid a UAF on a
> failed PM restore")) clear their vqs[] array on freeze and re-populate
> it via virtio_find_vqs() on restore. If vp_find_vqs() fails during
> virtio_can_restore() while the device remains bound, a subsequent
> virtio_can_remove() or freeze calls virtio_can_del_vq(), which bypasses
> if (!vq) return and passes the ERR_PTR() or dangling virtqueue pointers
> into virtqueue_detach_unused_buf().
> 
> Stage each virtqueue pointer in a local variable before storing it into
> vqs[i], and clear all populated vqs[0..i-1] slots to NULL after
> vp_del_vqs() on the error unwind paths.
> 
> Fixes: d2a7ddda9ffb ("virtio: find_vqs/del_vqs virtio operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin

If a find vqs call fails, no guarantees are made on the contents
of the vqs array. Just fix virtio can (which is very new)
instead of this mess in core, please.


>  drivers/virtio/virtio_pci_common.c | 33 ++++++++++++++++++------------
>  1 file changed, 20 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
> index 79d3395f3705..fb68c7cb7477 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c
> @@ -387,7 +387,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
>  	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
>  	struct virtqueue_info *vqi;
> -	int i, err, nvectors, allocated_vectors, queue_idx = 0;
> +	int i = 0, err, nvectors, allocated_vectors, queue_idx = 0;
>  	struct virtqueue *vq;
>  	bool per_vq_vectors;
>  	u16 avq_num = 0;
> @@ -419,6 +419,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  		nvectors = 2;
>  	}
>  
> +	i = 0;
>  	err = vp_request_msix_vectors(vdev, nvectors, per_vq_vectors, desc);
>  	if (err)
>  		goto error_find;
> @@ -431,15 +432,16 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  			vqs[i] = NULL;
>  			continue;
>  		}
> -		vqs[i] = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
> -					     vqi->name, vqi->ctx, false,
> -					     &allocated_vectors, vector_policy,
> -					     &vp_dev->vqs[queue_idx]);
> +		vq = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
> +					 vqi->name, vqi->ctx, false,
> +					 &allocated_vectors, vector_policy,
> +					 &vp_dev->vqs[queue_idx]);
>  		queue_idx++;
> -		if (IS_ERR(vqs[i])) {
> -			err = PTR_ERR(vqs[i]);
> +		if (IS_ERR(vq)) {
> +			err = PTR_ERR(vq);
>  			goto error_find;
>  		}
> +		vqs[i] = vq;
>  	}
>  
>  	if (!avq_num)
> @@ -457,6 +459,8 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  
>  error_find:
>  	vp_del_vqs(vdev);
> +	while (--i >= 0)
> +		vqs[i] = NULL;
>  	return err;
>  }
>  
> @@ -466,7 +470,7 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  {
>  	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
>  	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
> -	int i, err, queue_idx = 0;
> +	int i = 0, err, queue_idx = 0;
>  	struct virtqueue *vq;
>  	u16 avq_num = 0;
>  
> @@ -494,14 +498,15 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  			vqs[i] = NULL;
>  			continue;
>  		}
> -		vqs[i] = vp_setup_vq(vdev, queue_idx, vqi->callback,
> -				     vqi->name, vqi->ctx,
> -				     VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
> +		vq = vp_setup_vq(vdev, queue_idx, vqi->callback,
> +				 vqi->name, vqi->ctx,
> +				 VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
>  		queue_idx++;
> -		if (IS_ERR(vqs[i])) {
> -			err = PTR_ERR(vqs[i]);
> +		if (IS_ERR(vq)) {
> +			err = PTR_ERR(vq);
>  			goto out_del_vqs;
>  		}
> +		vqs[i] = vq;
>  	}
>  
>  	if (!avq_num)
> @@ -518,6 +523,8 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  	return 0;
>  out_del_vqs:
>  	vp_del_vqs(vdev);
> +	while (--i >= 0)
> +		vqs[i] = NULL;
>  	return err;
>  }
>  
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
