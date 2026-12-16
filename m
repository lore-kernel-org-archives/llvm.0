Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444079;
	b=yKe8712JkpMHWY+Lc1wTDW4447qhLTG2eFpAGx+lJzg4kE+L2E1SkWXIrITmZMKW4p34
	 gpw3N5Kz6IWWPqmaj7K2LYIPgVlNTDpkCy3NS8FUdLNgORV3GTrL/+Xnx6zO0Uw2S/mG8
	 hLMHqQ3QbrrokkTehDqGKujd9Qwf8lWDJY4qltTOeLHF07CMpLeGAm7xnewxB77h42DA/
	 RY/RbhU+mqkdAcKLphMLBuOOoghAzs6c5CYD79rbvLk1E7bq5wM/FJsjaTMCobMUkttJI
	 krtZqXkUI6M+h3eK+9wDjerp4QVCaqCUg9B4nUKzjkhYyZDamKEywo9+4DOS3xbUetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444079;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=EAfY7FirLlbwLYIxvVMLjDeL8wgFemR3FL8n9NuQRnB4wL6pdU25AYAbZ7O5Wkka3oB5
	 J/dVLgEWjKb7W3Wp2oXLKls+gno/ilS+YdmNxQxV64z2QIc40vgY1Gq3g5Y7lgDRMuVvh
	 l4IHJGt8pjIJDiFjO4aPuLITtl8mRDOi6XiPKlEYAtLV91tsoMIJUtLoQ3OzIEQcdIOga
	 zDcDGOj6epCfgXOCRDL4ysR9bGCHlgwKOPFJWXBmxwVGdQEhvzNW3riUrYh6MT1aOg1AL
	 pOOUoPZmz6IHqXoNTjQlymk+R+8wretbWpJDiWX0n7VN3x3nAZettBHQpiRg4rYqXog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G3e+k1S5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D595606A33C
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 18:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D595606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G3e+k1S5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797444077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=G3e+k1S5s3oqf1CA5UAhyuSPpMDKmnLGR6spo5rsctvfbjTTU+OuHX32FD5+HFDCq0r+LY
	ioqAh8k4q2xCP7BiOB5PSYkIetTYVED5Vl7GkbDkxanWXRiRISHDwXE8P2XmeSGViAN4Cb
	Q0V7mXC4/sq07TAwTMe1o6OoYYpXSvo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-462-g339_YhOMl-NFAp5FFL1_w-1; Wed, 16 Dec 2026 18:01:14 +0000
X-MC-Unique: g339_YhOMl-NFAp5FFL1_w-1
X-Mimecast-MFC-AGG-ID: g339_YhOMl-NFAp5FFL1_w_1797444074
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a68703d177so1400126f8f.2
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 10:01:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444073; x=1798048873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
        b=hdMn1l8GyN+DaxBMbeU6Ln36s3/2Xw5KdQos+sUrA1vLOOfhdNDDqMKKblkiTgYcih
         301MscGup3ylO4mL4R4pnNNWtjIMkabVSkFPR62XKMWUwW0Dfh+vLuZKf5us/Vq+lr+w
         3ctGgLLFvTNUG++k10op9QC0G5cT4uIn/w9wsC/ajlCiN/LRMIvtKMGltcnM85aaY0jR
         dd40GaOcID4GnbEcW7KgQS1lVgCQbmU6EZTah27ZOR6ID7xfW8y/tOVPIdxvy2bWKmio
         Ndh9MbReSewxA+0lmHNezStN+yOzZ2Ex1jeBICFWSVINoWDXim9amVL294/oNa0Nm569
         CLqA==
X-Forwarded-Encrypted: i=1; AL+hErEK16y8OrR6jc24n8tpSlKjXWADTz/smB8u86d8OhpxKTqxgpEgxhD9dQfM+28X5zJd9vBG@lists.linux.dev
X-Gm-Message-State: AB4q+uGcZkw+MzG5j6FC6RXEAHuT25QgYm/kwwya8KmLDJ8HednqWDy7
	39f7IGgaVIU0ijJIBeDGHkmSfFZ7bxDMD11+ii0GNzBN245v12TA3lHN6hKcJa0CEva97jebkI3
	ZCN6h/MQ9Z6ei6odI81FwWcK3k6aZpCk7Npzrj+jEB8ypBAMjQ/72fvg=
X-Gm-Gg: AZFdTZe5rIKwqBPRpeOegA36rNBBoFrGyvYvZf3dpOHXNFz+tYbKnltmsNkfHJRxkRC
	plPmnEcNV2eKy6TF70N0rb6heQf6UI9lhABA6vycfdlKFo7UPLWFYulc26xjBdUroKAIcgpwg1m
	OJnkAbJzTmCuaKE1/Jg0Qq/aaJjPcNUKHElnpfVFvZ1iQY5ApQBsGld4JhHkYqsLvfW9dfB+Hut
	qm6rOOghVFeWMsxOS526u+zAc0yk4hBXHPxrdO5LF22y/rxgR4wbpp9f6mpqbg2o8X5H6wlZ4Gk
	Bcv2JuD/EtCjDE6QOuy6ZILOXHdteHuwBoywRuOJ+maUdAF4Uh1zLi8KhX4h/l9zj79FihhyDiQ
	a+VuHyyVQdwtcCN67bElJTTMm77jH06IXfzuW0jc5UAJSD17qNOg3
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974938f8f.1.1797444072832;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974830f8f.1.1797444072116;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm6990469f8f.31.2026.12.16.10.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:11 -0800 (PST)
Date: Wed, 16 Dec 2026 13:01:08 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Elkin Cruz <elkin@google.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	llvm@lists.linux.dev, irogers@google.com,
	linux-kernel@vger.kernel.org, kuba@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] can: virtio: clear vqs[] on error and reset device in
 del_vq()
Message-ID: <20261216125638-mutt-send-email-mst@kernel.org>
References: <20261216175511.99239-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261216175511.99239-1-elkin@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: b7pgTtSI2W1sz3Kb7PanfUjwy5ghtO2kymgYNL4Lhmo_1797444074
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 05:55:10PM +0000, Elkin Cruz wrote:
> virtio_find_vqs() makes no guarantees about the contents of the vqs[]
> array when it fails: transports such as virtio_pci can leave an
> ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
> failure.
> 
> If virtio_can_find_vqs() fails during virtio_can_restore(), the device
> remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
> subsequent virtio_can_remove() or virtio_can_freeze() calls
> virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
> ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().
> 
> Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
> virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
> `if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
> any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
> or virtio_can_open(), after virtio_device_restore_priv() sets
> VIRTIO_CONFIG_S_FAILED) still resets the device before
> virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).



Please rewrite commit log yourself. I just can't read this style
extremely verbose and skipping important detail.
Format to follow:

	Currently ABC this is a problem if DEF because GHI but JKL as a result
	MNO. To fix this do PQR as a result STU.


> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> Changes in v2:
> - Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
>   virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
>   devm_krealloc, or virtio_can_open) resets the device before
>   virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
>   per netdev Sashiko+Claude review.
> - Rebase onto next-20261215.
> 
> v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/net/can/virtio_can.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..2326b9bf4813 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
>  		{ "can-rx", virtio_can_rx_intr },
>  		{ "can-state-ctrl", virtio_can_control_intr },
>  	};
> +	int err;
>  
>  	/* Find the queues. */
> -	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> -			       vqs_info, NULL);
> +	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> +			      vqs_info, NULL);

so init directly with the declaration?

> +	if (err)
> +		memset(priv->vqs, 0, sizeof(priv->vqs));
> +
> +	return err;
>  }
>  
>  /* Function must not be called before virtio_can_find_vqs() has been run */
> @@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
>  	struct virtio_can_tx *can_tx_msg;
>  	int q;
>  
> -	if (!vq)
> -		return;
> -
>  	/* Reset the device */
>  	virtio_reset_device(vdev);
>  
> +	if (!vq)
> +		return;
> +
>  	/* From here we have dead silence from the device side so no locks
>  	 * are needed to protect against device side events.
>  	 */
> -- 
> 2.98.0.rc1.299.g237ac43ce3-goog
> 
