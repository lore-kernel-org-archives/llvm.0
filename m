Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137309;
	b=5WN4+gjbfvhxg7uDFlrQOXsiFNq1rcfQatIhnC6tpE6yN8/sc1hAIXAnxPIB7g5q+Bv0
	 NjK9Fl+KlZaeMYeZ6bne/xp5d2t9mmgqC4PlEFov1yKbXf1q9hDD485XYGJR4a2vNBtgu
	 doOpFFPY3u+D1wrniYQlglM709SdYwzdeAEqVY5KfAdk/CWbncf/VxWSTMfH7nZJ7Fw6m
	 RW5bYEqLnwYJsTK0n1gqerwLJw/IryuOcjChPvvTBk/Qb2oHL7Kj8RPM8HYO38agPwhso
	 7MCgiLEJ9cY/sznVIUIXlOTwoSyj9S1RRmE7ZMGirzGtSKi+H6VctGwKZTk9BYs1yMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
	b=UhqzenzGFMpszRrUI2U81Y6tzPcTpMIsgypYI7VEk3OoOE8yh9LE5e80bU2qQK3frE1e
	 yCwJ2INKrnCKDSSYqnsU4fVa/ttKlyZirgUcc5a0m3NVQ8L2pCH7ZGhf7UGyVJv8jphpW
	 PNIv+izzq7sMXmef3ohDTbehny5z6tTml+zdVM6uAh3C9U+X34+kboJPXZ5zdGK6+kZPR
	 LdS39k9pWqw61qenhkxVNyUZzhX/xQplbwV9rFBpo6+T+clKrDgUrcXZe3XTwZG1x4IIv
	 1DPEy3BjsZg1RPDPWP4Zfqzh3ZsLkEGr9GXO4l6nJrkwAZ4Gp74Q4ovgN/baSxKuA6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwE05f1S;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591F6606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 15:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwE05f1S
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso105962275e9.3
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 07:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137308; x=1796742108; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
        b=OwE05f1S+RlXDphdgYXM2FJR0UQ2uZQN2FRRcv6G3jivY4r5rsel56ZykStNPrbbk0
         TT9XokvqGz/2wtzE7wbPQ2Jyq4lOClmAzBM2HLhxSkN13pLX8lc3ovVYR1Cmf+YcKzbi
         2jcVbwnnPqFQ0En1MDu0umLs7bLCKMV70bcRF9u+5dF4B6BYhm51K0oNBtethBcWltmB
         kKvxYHd4yOOrWf71dwMOAozo+pU/Yes9C86ZvW2dF48dpl7KUbTfkywGaGbWVgBoXP9h
         2xOW+Rh4PKEXvdDF2ep+sj6Mxy6FKhrDMGTM8NMR+aCVi7amWcvEG6BycSNEU7Y+eLfK
         XN4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137308; x=1796742108;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
        b=LAGmsXvkfUABviDfdlNWkbDDhdyDAdPNYvKBIftswLmVAT74iu0ORMQ8Lb1yjEAjKe
         fxKQNxmquHnhKF9ISLRHMSFdeVbjJSo/ZFAAg5tiAZS1Uz/W2ahuCjqyDLCLZ4lemUnU
         stopdhvFo3yS4oXLtHJjE57dTPA/c4NP5BRIhKjvO6iNiLTM5q4UaSR0qz+NGFC1MN4q
         eoB0vF6k5/HjKGcBlHAh6iAJrb7qvwG+awiqFCjbYNXO3P20VkC+t3BxXbOGmHfjYwPT
         aMbofXwBhNX6nT/HYu/JNtaOMjrmd9zjsf/7xn/9nUe72xN65wS/a9LL4vvGKArxl85I
         hdqA==
X-Forwarded-Encrypted: i=1; AL+hErH3nGDr5YTxL1i9D6pWfI8Husldtdd9+pVPyKFGT8MSL3WHATJ1NCJ4ldkCUbx2zx2fCOim@lists.linux.dev
X-Gm-Message-State: APuU4Z8fMrnH+ma8uca1kSgb85guDZFsenITGm6g3wN4QlIog1iAySwa
	TAf9cAN3F9It90B0ZTuedQJgpWJH9Y/8+oevrium513i2g2vnQAkVvVd
X-Gm-Gg: AZFdTZdWwOH59JCuF0XuOdyRQBKudKnsnqdG3WvNtYp66m3deU/+O7RABeSOXOMqRYC
	9ePL6DkW2uQbxY/G1D5sc6Q7Zsy2YAcOZcLP93lB6zvR/XzLTxBt6AeZOQTaCacQHzjddNbDR3d
	heDKXGVWmbxYrcMxa1GAF1VEzKBlZcUDdFO07VR/6y8d1FVtCKTo/pIHf73QkKG7O300RXEQ77M
	c683QMnRs4QFV5j/Zk3sb6DixBv6WCsEsJkYG0Y3MtZXn/kutSo3TDsfSWsIiqgvpFFMG2r2vIf
	0gGNFSJLq+wFjY+Lm1M0VG6uMGyAvpxPUW2cEtIH9C+UPGEZh9r9p3RpU1vg+kN+TmRaC6qXtJ9
	2mFcox5itLlqKlke7F6OiobjRy9zKUI/yUqNeEQRnmggzUvF3RD/NgE0dFevXVbq/Wbq+KYqIOk
	yMnakJmgBHbaS5nmxPjeqHZuz7nAq0YrzySKayeU0zVJMNCW5zjmE5mAnWR8z1/XqLkxK+M0jWt
	7jp6y4aj0+ZkKlJ6SDSFEpCkoXrGekpZkUD0UgFxBURI+o3XpAvRHuuxBKNMnHUwIKAxuQw5ISe
	SNoOmD/r7d9r4VaAyq+mGSobJO1z/s4=
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbc9f80be9mr84968175e9.1.1796137306000;
        Tue, 01 Dec 2026 07:01:46 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88f148aasm412670985e9.0.2026.12.01.07.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:01:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH v7 09/43] Documentation: ABI: vkms: Add current VKMS ABI documentation
Date: Tue,  1 Dec 2026 16:01:32 +0100
Message-ID: <aw7hQYfQpZDqv2RR@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-9-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-9-21194cda2468@bootlin.com>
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
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 12:28:52PM +0100, Louis Chauvet wrote:
> VKMS recently introduced a ConfigFS API to configure new devices.
> Add proper ABI documentation.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  Documentation/ABI/testing/configfs-vkms | 123 ++++++++++++++++++++++++++++++++
>  1 file changed, 123 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
> new file mode 100644
> index 000000000000..26e7f81b5b7d
> --- /dev/null
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -0,0 +1,123 @@
> +What:		/sys/kernel/config/vkms/
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +        This group contains sub-groups corresponding to created
> +	VKMS devices. Creating a device named "vkms" fails with
> +	-EINVAL: that name is reserved for the default device
> +	created by the create_default_dev module parameter.
> +
> +What:		/sys/kernel/config/vkms/<device>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the VKMS
> +	device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	connectors of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	connector <connector> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/status
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Connection status of the connector. Possible values:
> +	1 - connected, 2 - disconnected, 3 - unknown. Changing
> +	the status triggers a connector hotplug if the device is
> +	enabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible encoders
> +	for this connector.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	CRTCs of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs/<crtc>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	CRTC <crtc> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs/<crtc>/writeback
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable writeback connector support for this
> +	CRTC. Value: 1 - enabled, 0 - disabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	encoders of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders/<encoder>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	encoder <encoder> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders/<encoder>/possible_crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible CRTCs
> +	for this encoder.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	planes of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	plane <plane> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/type
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Plane type. Possible values: 0 - overlay, 1 - primary,
> +	2 - cursor.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/possible_crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible CRTCs
> +	for this plane.
> +
> +What:		/sys/kernel/config/vkms/<device>/enabled
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable the VKMS device. Value: 1 - enabled,
> +	0 - disabled. Enabling validates the device configuration
> +	and fails with -EINVAL if it is invalid.
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
