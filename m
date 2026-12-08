Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737793;
	b=tQKw8/0LEo3foUqgcB3oU6Buk2ieCsZeTJ1gVP6jU2gfZXiCvHa85MEraC5I1clUmF2Y
	 BUfhnHPSliDz9KRK+1bYltOiaIDSPThMnuJ0cI4nbRJ09AomJ0/l/FzwGe6ToiVWQ7H4R
	 HtfaeJU0p49uGM3hU4DK9wy+/F0dzPcAd49+ZcgY0sBsGvldZDfhuoF9M6Ue3h18/QdqI
	 xmDiyBVUHSvXBkM2uWSbrezsSkkJdcamUwKJxixTyE/mb3HvcEVaqtgG8uY0E/py0w0dt
	 cGECE/Vjljq0Pgy7mUAF9/cEnR39wFEZf84y9MPqHm9N1xJlgn7vdLOhiien5M2OcAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j0+O0NZSfBNKdq/zaZbMMZuCAO8HSvS3OijKQ5opD0k=;
	b=Cs3X/Ac0NwRtVOKWuyiXTScv476WAxbyOhU+ZYIdwPXPJgGlXq9BL3UzsFKxnLJUAdSE
	 8+ZavoKuyYqgyomrWpZBTQgUIi/rHpeYQ1R9FuxHYoR0Ia9fc8U1f6wHA45epjLhTh48v
	 ac0owAdvoPPR+swR++7+hiCd3FTcEaba/CWzWdsjjlrTpkNkRjB3ikTVmCO5kOvheovs6
	 Llr0RQQVONUaa/sCiqKS81IBqff2XDYEfqmLqmPW27cV6NrdUl+hl0o0Hfqm+0NjcJv3z
	 fzvMIVbcV5v/AWq/XQN/wA48Y1lmR14RtuXgseEkYzLFlT9ukzzU6dlAtTDVjrszFYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdYeXgLK;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC68D606A6BC
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 13:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC68D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdYeXgLK
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3714685f8f.3
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 05:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737791; x=1797342591; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j0+O0NZSfBNKdq/zaZbMMZuCAO8HSvS3OijKQ5opD0k=;
        b=XdYeXgLKotdkZ1lxVQ8KxGCpCj6VIlU41WGdNzJUQVOIWGcOvAPYiXshmsbjctUIAm
         kEUnT24ewf909KnY3lfwDwP6rawW8mKzq7ttu3ZmYcwjW3BfwMB6ZAPiFlbP6ExyFmx3
         i6ABoQuh6m9PF/3CoLIOWYt5sbSowRdxFSTiflfyj8DKdeEWGKc9BbYryAv3LrBykTrA
         HT2rY1I1hPu93jzcHBNpKJTsCzHpJz5JeplO5V3TfNp9wnfao4V3/liOmf6aeegQfOyQ
         FjOwtSm2579tzPuU3VITLTrU5AbG1ed/WSlYeLO5tEzGaEO/StnL0V6DOjbswlbNF+mA
         65Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737791; x=1797342591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j0+O0NZSfBNKdq/zaZbMMZuCAO8HSvS3OijKQ5opD0k=;
        b=ymUjhY9STPAjiZk9j8Gqes0iPD3xdCePEymoSz8D7on1leMfRLhnz+iSnL/jHPKVia
         +8vAzcjMH0uUmoNKtZ8X3KUDkXmsfvYdfMMA21a2oEAS+OA8TnihI15iX3xvB7xP35qw
         eT4l2XLVGdVvdCr5E/ZCGWPShTWSmdfJ+YjYNXQmYEgGxRxTl7gIFDv+JrfGZWjjDt+D
         bpx8yhhPbUyMdod52guJWVcq1GY/lLMu/hpVhL+2Np04DXERu8R/Tl9ub/w0I/Y1EvEi
         1+jvVY2fizctvz3llOa9cK74/2mRSzBLaonnriO0jXTSrey8JOMeruIk4zY+/oYPzz1X
         wmHA==
X-Forwarded-Encrypted: i=1; AL+hErHG2oSVH2oOG8M01DLUynR0PTxiXmbz0tdvF4XZ5KYi4DT55zOaJaKyn1u9eU4A4MPGHzMc@lists.linux.dev
X-Gm-Message-State: APuU4Z9IXafJtOkax9tIl9tYCYmzjmq/WkFTJQ6P8yd74oRolvVHw3cj
	OQSOY0QizrHwRMyajCsO+HWxF7WxUXGeUbXZOqwa93XJkeflNkui0dpU
X-Gm-Gg: AZFdTZdeil6U17OFTX+vhqd+lujGHw310BqSsO6T0ymuQWe5iOZ6mctnxQSEZTnLTTg
	eh8qnI6gKJn8NxWPsWy9AiGGpQgKVkKXZod0RLYPyWAKjtsPJDyzoE5xGKjJ7ks+Q6Q2WMKf1FE
	nchdundo5zauKod+fusQdsqRru2YeMEb/TDClH9RMx6gMN0mqChvD3UwrQGjSrGOBbcnfuunBH4
	sSxgGGEDtxzuvYXml3ATxk/usy+MJ6X1ji0uL+a0iIImpgNodJWMlHxDP4FyDgZHADAPtZonILi
	fyi/G6114SXbKcVIIGqUT1r3fXwt9kSvDVFl2TfmRSzsA7592uCQe25tS1v6MSwja6cp0YCyTAv
	wikwmU7HQLB99KFkJnDBkirDLKne5zx2WF1xLlRPtUjfHRbHBM5WrMBhq9y60PyUlWLdGpQNHav
	4wHQYj5T2pBvd1oVstDdLI9OoQUPGpOYQ2EiB8rr9iRiSKo9lCEb4pgZp7IG77DMFErtv6G8nZP
	AqvcDac2Cy7KXucqnrSXD27eYidbw9MC8RoKlwuU5S7FWl30mJUZmN9u2QpMzZ7LjnG+GUd9geC
	2zMwynfHiYvzVcFPpENnuSMtRznkjhWDMzbtyNeOki7yWxUGTZB3z0GuARjAMfzgKAUN/Ckf8H9
	PLg2GNUXVEFViv2qBRg==
X-Received: by 2002:a05:600c:1d15:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bbeb8dd644mr298459035e9.22.1796737790807;
        Tue, 08 Dec 2026 05:49:50 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:50 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v24 10/15] net: Document PCS subsystem
Date: Tue,  8 Dec 2026 14:49:04 +0100
Message-ID: <20261208134922.236684-11-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add extensive documentation of the new PCS subsystem and the fwnode
implementation with producer/consumer API.

Also update the sfp-phylink migration guide.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 Documentation/networking/index.rst       |   1 +
 Documentation/networking/pcs.rst         | 263 +++++++++++++++++++++++
 Documentation/networking/sfp-phylink.rst |  44 ++--
 3 files changed, 281 insertions(+), 27 deletions(-)
 create mode 100644 Documentation/networking/pcs.rst

diff --git a/Documentation/networking/index.rst b/Documentation/networking/index.rst
index 44a422ad3b05..3fce8f6ac089 100644
--- a/Documentation/networking/index.rst
+++ b/Documentation/networking/index.rst
@@ -28,6 +28,7 @@ Contents:
    net_failover
    page_pool
    phy
+   pcs
    sfp-phylink
    alias
    bridge
diff --git a/Documentation/networking/pcs.rst b/Documentation/networking/pcs.rst
new file mode 100644
index 000000000000..a933a674f38c
--- /dev/null
+++ b/Documentation/networking/pcs.rst
@@ -0,0 +1,263 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=============
+PCS Subsystem
+=============
+
+The PCS (Physical Coding Sublayer) subsystem handles the registration and lookup
+of PCS devices. These devices contain the upper sublayers of the Ethernet
+physical layer, generally handling framing, scrambling, and encoding tasks. PCS
+devices may also include PMA (Physical Medium Attachment) components. PCS
+devices transfer data between the Link-layer MAC device, and the rest of the
+physical layer, typically via a serdes. The output of the serdes may be
+connected more-or-less directly to the medium when using fiber-optic or
+backplane connections (1000BASE-SX, 1000BASE-KX, etc). It may also communicate
+with a separate PHY (such as over SGMII) which handles the connection to the
+medium (such as 1000BASE-T).
+
+Remark on usage of .mac_select_pcs and fw_node PCS
+--------------------------------------------------
+
+There are generally two ways to look up a PCS device.
+
+1. MAC OP struct .mac_select_pcs (considered deprecated)
+2. Internal PCS handling with ``num_possible_pcs`` and ``fill_available_pcs``
+
+Implementation 1 leaves the entire handling of the PCS to the MAC
+driver with the selection of the PCS driven by .mac_select_pcs.
+Custom implementations are required if the PCS is external to the MAC
+and needs to be handled by a separate driver.
+
+Implementation 2 makes the phylink core code to select the PCS
+provided by ``num_possible_pcs`` and ``fill_available_pcs`` either
+via internal MAC handling or firmware node (fwnode)
+
+Implementation 1 is considered deprecated and it's suggested to
+switch to implementation 2 and where possible switch to firmware
+node design.
+
+.. _pcs_fwnode:
+
+Looking up PCS Devices (fwnode implementation)
+-----------------------------------------------
+
+The lookup of a PCS device follows the common producer/consumer implementation
+used by similar subsystems with a ``#pcs-cells`` on the producer and a
+``pcs-handle`` property on the consumer::
+
+    pcs: pcs {
+        // ...
+        #pcs-cells = <0>;
+    };
+
+    ethernet-controller {
+        // ...
+        pcs-handle = <&pcs>;
+    };
+
+On :c:func:`phylink_create`, phylink will use the ``num_possible_pcs``
+value and ``fill_available_pcs`` helper function in
+:c:struct:`phylink_config` to compose the list of available PCS that can be
+used for the phylink instance.
+
+Phylink will then internally handle the selection of the correct PCS for
+the requested interface mode based on the interface modes configured in
+``pcs_interfaces`` in :c:struct:`phylink_config` struct and
+``supported_interfaces`` in :c:struct:`phylink_pcs` struct.
+
+A PCS is considered eligible when the requested interface mode is present
+in both ``pcs_interfaces`` in :c:struct:`phylink_config` struct and
+``supported_interfaces`` in :c:struct:`phylink_pcs` struct.
+
+In :c:struct:`phylink_config`, ``supported_interfaces`` lists the interface
+modes supported by the MAC, and ``pcs_interfaces`` identifies the modes that
+require a dedicated PCS.
+
+For the special implementation where the PCS is internal or part of the MAC
+and a dedicated driver is not needed, it's possible to leave the implementation
+of the PCS to the MAC driver and just implement the ``num_possible_pcs``
+value and ``fill_available_pcs`` helper  function in
+:c:struct:`phylink_config` referencing the local :c:struct:`phylink_pcs`
+struct allocated from the MAC driver.
+
+.. _pcs_consumer:
+
+Using PCS Devices
+-----------------
+
+To use a PCS, either implement the ``mac_select_pcs`` callback of
+:c:struct:`phylink_mac_ops` or configure phylink's PCS selection through
+:c:struct:`phylink_config`. For phylink's PCS selection, set a positive
+``num_possible_pcs``, a ``fill_available_pcs`` callback and a non-empty
+``pcs_interfaces`` bitmap together. If the port can operate without a dedicated
+PCS and none is described, leave all three fields empty and list only the
+interface modes that can operate without a dedicated PCS in
+``supported_interfaces``.
+
+The fwnode implementation exposes simple helpers to parse the PCS from
+the fwnode :c:func:`fwnode_phylink_pcs_count` and
+:c:func:`fwnode_phylink_pcs_parse`. The :c:func:`fwnode_phylink_pcs_count` helper
+takes the fwnode where the ``pcs-handle`` should be parsed and return the
+number of PCS entries described in the fwnode.
+The :c:func:`fwnode_phylink_pcs_parse` helper takes three arguments,
+the fwnode where the ``pcs-handle`` should be parsed, an allocated array
+of :c:struct:`phylink_pcs` pointer where to put the parsed PCS from the fwnode
+and the maximum number of PCS to parse.
+The parser fills the array with the available PCS and returns the number of
+entries stored. It skips individual references for which :c:func:`fwnode_pcs_get`
+returns ``-ENODEV``. If the fwnode lacks a ``pcs-handle`` property, the parser
+itself returns ``-ENODEV``.
+
+A phylink instance may use multiple PCS devices. The maximum number is reported
+through ``num_possible_pcs``.
+
+It's mandatory to specify for what interface a PCS is needed. This can be done
+by filling the ``pcs_interfaces`` in :c:struct:`phylink_config` struct.
+If the requested interface mode is not present in this bitmask, phylink does
+not search for a PCS for  that specific mode. (example MAC doesn't need a PCS
+for SGMII but require one for USXGMII)
+
+Starting with a zero-initialized configuration, the following example adds
+USXGMII only when :c:func:`fwnode_phylink_pcs_count` finds a PCS reference.
+The count is zero when ``pcs-handle`` is absent or ``CONFIG_FWNODE_PCS`` is
+disabled. A reference still counts when its provider has yet to probe::
+
+   static int mac_fill_available_pcs(struct phylink_config *config,
+                                     struct phylink_pcs **available_pcs,
+                                     unsigned int num_possible_pcs)
+   {
+        struct device *dev = config->dev;
+
+        return fwnode_phylink_pcs_parse(dev_fwnode(dev), available_pcs,
+                                        num_possible_pcs);
+   }
+
+   static int mac_setup_phylink(struct net_device *netdev)
+   {
+      struct phylink_config *config;
+
+      // ...
+
+      config->dev = &netdev->dev;
+
+      // ...
+
+      __set_bit(PHY_INTERFACE_MODE_INTERNAL, config->supported_interfaces);
+      __set_bit(PHY_INTERFACE_MODE_SGMII, config->supported_interfaces);
+      __set_bit(PHY_INTERFACE_MODE_1000BASEX, config->supported_interfaces);
+
+      config->num_possible_pcs = fwnode_phylink_pcs_count(dev_fwnode(config->dev));
+      if (config->num_possible_pcs) {
+          config->fill_available_pcs = mac_fill_available_pcs;
+          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->supported_interfaces);
+          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->pcs_interfaces);
+      }
+
+      phylink = phylink_create(config, //...
+
+Phylink allocates a temporary array of ``num_possible_pcs`` pointers to
+:c:struct:`phylink_pcs` and passes it to ``fill_available_pcs``. The
+callback fills the array with pointers to existing PCS instances. It must
+stay within the capacity passed as the third argument and use the array
+only for the duration of the call. Phylink frees the array after processing
+the entries.
+
+Phylink calls ``fill_available_pcs`` during :c:func:`phylink_create` and can
+call it again to refresh the list on provider notifications.
+
+Phylink manages PCS attachment, selection and detachment. Each PCS can
+attach to only one phylink instance at a time. The MAC driver or PCS
+provider owns the PCS and must keep it and the resources used by its
+callbacks valid until teardown completes. For a PCS supplied directly by
+the MAC driver, this means keeping it valid until :c:func:`phylink_destroy`
+returns. For a provider's PCS, keep it valid until
+:c:func:`fwnode_pcs_del_provider` returns or managed provider removal
+completes.
+
+.. _pcs_producer:
+
+Writing PCS Drivers
+-------------------
+
+To write a PCS driver, first implement :c:struct:`phylink_pcs_ops`. Then,
+register your PCS in your probe function using :c:func:`fwnode_pcs_add_provider`.
+The :c:func:`fwnode_pcs_add_provider` takes three arguments, the fwnode where
+the PCS provider should be registered to, a xlate function to return the requested
+PCS based on ``#pcs-cells`` and a pointer to reference private data for the xlate
+function.
+
+The PCS will then be registered to a global list of PCS provider that the
+PCS fwnode implementation will use to parse it.
+
+For the simple case where the PCS driver expose a single PCS,
+:c:func:`fwnode_pcs_simple_xlate` can be used as the xlate function.
+
+You must call :c:func:`fwnode_pcs_del_provider` from your remove function
+on driver detach.
+
+A devm variant, :c:func:`devm_fwnode_pcs_add_provider`, is available to
+automatically release the PCS provider on driver detach.
+Arrange for devres to unregister the provider before releasing the PCS and
+the resources used by its callbacks.
+
+It's worth to mention that xlate function MUST reference already allocated
+:c:struct:`phylink_pcs` pointer and MUST NOT dynamically allocate new PCS.
+The returned pointer is used to identify the PCS across provider lookup and
+removal notifications.
+
+Late PCS registration handling
+------------------------------
+
+It's possible that a PCS becomes available after the MAC finishes probing.
+If the provider has yet to register, :c:func:`fwnode_pcs_get` returns
+``-ENODEV`` for the reference. :c:func:`fwnode_phylink_pcs_parse` skips that
+reference, so MAC probing can continue.
+
+This is to prevent race condition with particular devices that register
+MAC and PCS with USB or PCIe and require the MAC to be registered before
+the PCS.
+
+The phylink logic correctly handle this special case and keep the phylink
+instance in a fail condition.
+
+Each phylink instance with a non-empty ``pcs_interfaces`` bitmap registers
+for PCS provider notifications. When processing a provider addition or
+removal, the ``pcs_provider_notify()`` callback reparses the available PCS
+through ``fill_available_pcs`` and refreshes the instance's PCS list.
+
+Removing the active PCS forces a major reconfiguration if the link is
+enabled. If a previous major configuration failed, a change to the PCS list
+forces a retry while phylink is running.
+
+In an SFP scenario, with no currently usable interface, phylink defers module
+insertion with ``-EAGAIN`` if the module supports an interface listed in
+``pcs_interfaces`` and the SFP socket waits with its transmitter disabled.
+After phylink adds a PCS to its list and refreshes its interface mask, it
+calls ``sfp_upstream_retry_module()`` and if there is usable interface,
+the SFP the module insertion is retried.
+
+Advertisement handling
+----------------------
+
+For links without a PHY, phylink preserves user advertisement restrictions
+when it rebuilds capabilities after a PCS provider change. This includes link
+modes restricted through ``ethtool -s`` and pause modes restricted through
+``ethtool -A``. Removing an SFP module clears the restrictions for that
+module.
+
+With an attached PHY, phylib owns the active advertisement. Phylink limits
+the initial PHY advertisement to the validated link modes. A PCS provider
+refresh subsequently revalidates phylib's current advertisement for
+phylink's own state. The ethtool settings path filters the request against
+the currently supported modes before passing it to phylib. Modes filtered
+out of a request while the PCS is unavailable must be requested again once
+those modes are available.
+
+API Reference
+-------------
+
+.. kernel-doc:: include/linux/pcs/pcs.h
+   :internal:
+
+.. kernel-doc:: include/linux/pcs/pcs-provider.h
+   :internal:
diff --git a/Documentation/networking/sfp-phylink.rst b/Documentation/networking/sfp-phylink.rst
index 5bf285d73e8a..90d8fa1a6972 100644
--- a/Documentation/networking/sfp-phylink.rst
+++ b/Documentation/networking/sfp-phylink.rst
@@ -311,33 +311,23 @@ this documentation.
 
         priv->pcs = lynx_pcs_create_mdiodev(bus, 0);
 
-    Some PCS can be recovered based on firmware information:
-
-    .. code-block:: c
-
-        priv->pcs = lynx_pcs_create_fwnode(of_fwnode_handle(node));
-
-12. Populate the :c:func:`mac_select_pcs` callback and add it to your
-    :c:type:`struct phylink_mac_ops <phylink_mac_ops>` set of ops. This function
-    must return a pointer to the relevant :c:type:`struct phylink_pcs <phylink_pcs>`
-    that will be used for the requested link configuration:
-
-    .. code-block:: c
-
-        static struct phylink_pcs *foo_select_pcs(struct phylink_config *config,
-                                                  phy_interface_t interface)
-        {
-                struct foo_priv *priv = container_of(config, struct foo_priv,
-                                                     phylink_config);
-
-                if ( /* 'interface' needs a PCS to function */ )
-                        return priv->pcs;
-
-                return NULL;
-        }
-
-    See :c:func:`mvpp2_select_pcs` for an example of a driver that has multiple
-    internal PCS.
+    PCS that should be recovered based on firmware information should implement
+    the external PCS as a :ref:`PCS provider <pcs_producer>` and reference it
+    with the use of PCS fwnode helper :ref:`PCS fwnode helper <pcs_fwnode>`.
+
+12. To let phylink select the PCS, set a positive ``num_possible_pcs``, a
+    ``fill_available_pcs`` callback and a non-empty ``pcs_interfaces`` bitmap
+    together in your :c:type:`struct phylink_config <phylink_config>`. Set
+    ``pcs_interfaces`` to the interface modes that require a dedicated PCS.
+    If the port has no possible dedicated PCS, leave all three fields
+    empty.
+
+    Refer to :ref:`Documentation/networking/pcs.rst <pcs_consumer>` for
+    further details and examples.
+
+    Notice that the previous implementation of populating
+    :c:func:`mac_select_pcs` is considered deprecated in favor of the new
+    described above.
 
 13. Fill-in all the :c:type:`phy_interface_t <phy_interface_t>` (i.e. all MAC to
     PHY link modes) that your MAC can output. The following example shows a
-- 
2.55.0

