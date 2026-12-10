Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906095;
	b=m+TrtmdYt7gTmz4GzzczyfK9k0u/NrHDnQ8xEAWWS2QTjAKOI9MXQjJYiohB3AA3Mw0w
	 4M4eqgeWsM1ed8HLMNvq6rYaq8FnaS7BnWZ/kYK0FllXm1umrt4Xn3InklG7nKYl9SrAr
	 S1Bb8VIVL53xki84qmbfjA7IPupDHeMC96iSLSoE1IqJxBi/3XBGzO3I6UNhCVsU2+Uh9
	 FVLl6Rj32J2rXV77k+7PUUWgMMox/dJ8czXJ0wWEq7r/5UZMWOq8Ecalce+TTGuA+zzto
	 6e+hsNVCApCAwjPnFXCVAI490dwbvWf2glhBMsYZtvK0po21s+WAdrCtncGMDz9cvZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3rP8Zaly68pfeaTMoyPFtqEKB9Bu41FieUoXzgCfvsA=;
	b=bURsQa9ekImVeOHa87GMbzBKA5A1svlYv7Ah8GtSqUQvgt6qjgBr+WmfHcuKlj4VGLTJ
	 rm+NqucxiRm/XUfRy/ccZpS35MQxmJKRS9b6Bxcw5b8ShlDfh/Ev8EaAkaVVcjgx+VEzd
	 OJdZG19YrSIN/cu/p+dr36MCwilIuHLp9mhAAqvPRK0jnzNGyBSA3FIbDvkYQX2t0NwhR
	 xJHAJyvbea9+ZupvxS5+OR+vYiyyjn/Wm1lvIukqMt5vI0GRBgx743YOY+AHLn/VrJSdE
	 RXfHmiC1DYB04S/s95ZTOeld41xRetYiCtN2U7L5yogIMjVCdkzkfffHEaPERkyoVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dat387pb;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65B7606A335
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 12:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65B7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dat387pb
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1177674f8f.0
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 04:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906093; x=1797510893; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3rP8Zaly68pfeaTMoyPFtqEKB9Bu41FieUoXzgCfvsA=;
        b=dat387pbFZbR2L7aWx4DA8S6lpkLsBNKq9mAhj20T6imwfE7WAFKl5/fTU9luamPb8
         J6vPzu9ekr8XpO13k8aDwIuyh5eZqdqAoae/cxZ1HtUdxxga+dGM6RgOdkuvKgske2tG
         kclKKtqtx2q7MIqDBPjrdRIiKu8hBQ49A1pxijvHkV42ONWGGoQAv/q0NyEpSj0uywpX
         xT/US4zJRRMEe9CKskKSTYuGbHHqTnLL+H0uuC5CHgXkhBsU5QDxqYzOnjyevmyJ/x5i
         cd28OsysOHubrh66BOCCw/cnltUH5Fzm69beiZgYKyNycquu4+qrzdkJ41hX817vd+M3
         SnLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906093; x=1797510893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3rP8Zaly68pfeaTMoyPFtqEKB9Bu41FieUoXzgCfvsA=;
        b=UOKB+0pGnkwYmeQTAjVzwuJo6iNRr4FZlYua/koR285+gbkSxe/FWVZ+wBx2pyLWu8
         x04e4mSotkfLy6rHQetnd7ghCxtnD1ZMYp00HUvlvqMXKl7kwkH8e2JITZboUGqtmnuC
         vo4BWVjD9wYIcxexjVj3c3nQXICw8zPI6WwUEpGYsTdUw9O0RzJD19kmeDEUimF8HwFZ
         wIv6XzgfYzXBU6u38Zyz3EEvrinMOlbny28rhf5M1r3FYJjLG7x48TM+4Z96cqSSY+Vd
         BcLH6HXcC87GbZNXtQvqO/CEwIxdWvgm3qquyBBy10D5zBCGImRRCjt0C9+uN0Buo9Ge
         G3bw==
X-Forwarded-Encrypted: i=1; AL+hErGs4uKoPqFpFO9pC0j9zxBchGPolst5H+dgNgKW8HuAVzgMAuAy2MfjW5xGV0o6I3VAvK57@lists.linux.dev
X-Gm-Message-State: AB4q+uHHLOrRJoY7QgWE0YiNrdbPrGmXXKn2CXPl4ESB+MQJ9kXrXEaD
	bM+YIodUsfy07KePImFEVv0uP5+r5lC+qN8q5IfppSsak1fnuNOiGh67
X-Gm-Gg: AZFdTZckwqLIIViZn+ihVFP/X9L4QojPBAyw/EiFinwc9D3YwTSy/3D/U7B2QZzgv7c
	A88R2PQTDVnWKuQX8J9fp9xYCIZOkDzCenW4itF8wBHeY0z7zuBUEk6AsYmqqQEC7OQ7nER8m/Z
	MaPP84aCg9Zbr0FCXw0I4u7IQl7E+wjNIhaery4LUrPYn3ijXehEchJNAdmucfqQ9KqeBK2jLcF
	6hORR/MDj2T3L1x/LtfM8DUxZ84XxYsl4z0JRiruREko/30nQkh2vYcaEIX1G2OoLOwc1uXG6lw
	4s6tVQwKHT9ktTMeGOzMvHamnbf778H0q9Wa/pn086uu9N6pIg1MTpyfOVvo4eQpoyxeSN0El7+
	nhBZEGPyb5QzHtbL5x3B1h9MFp7flYj5eBZc9/0As6QL9995LdixRlUrarFg0jsnbAoVs64zRLr
	07i/aoyUa0yN7xPhUu/McM8ZKFaB09oSnm4indzu5V4+PeFGFIgBnzPWLa6Qx/6dRjqBUaiRQtn
	8rycxNlvqSx58SypfYrRM5Azu415SgKve1uEvz/F+Bf9jCb/QPDrC5JuD1z6mkh69FB05s/PIRK
	+CLeFZhSKIB/UCLkNvDyJC7Atf1lUO4qz+xZowuD/5ubEvVlq5/oKFHuSKB3CN6c6q+NcqesVQj
	ABaLEUZsb/5FCy591v36c8H5rC1+EHf1Jow==
X-Received: by 2002:a5d:594a:0:b0:4ae:43e9:da61 with SMTP id ffacd0b85a97d-4e040bf75bamr6428729f8f.4.1796906092838;
        Thu, 10 Dec 2026 04:34:52 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:52 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 00/15] net: pcs: Introduce support for fwnode PCS
Date: Thu, 10 Dec 2026 13:34:27 +0100
Message-ID: <20261210123444.1105789-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This series introduce a most awaited feature that is correctly
provide PCS with fwnode without having to use specific export symbol
and additional handling of PCS in phylink.

At times there were 2 different implementation (this and the one
from Sean) but Sean agreed that this can be picked and used in favor
of his implementation as long as his case with race condition is
correctly handled.

---
First the PCS fwnode:

The concept is to implement a producer-consumer API similar to other
subsystem like clock or PHY.

That seems to be the best solution to the problem as PCS driver needs
to be detached from phylink and implement a simple way to provide a
PCS while maintaining support for probe defer or driver removal.

To keep the implementation simple, the PCS driver devs needs some
collaboration to correctly implement this. This is O.K. as helper
to correctly implement this are provided hence it's really a matter
of following a pattern to correct follow removal of a PCS driver.

A PCS provider have to implement and call fwnode_pcs_add_provider() in
probe function and define an xlate function to define how the PCS
should be provided based on the requested interface and phandle spec
defined in fwnode (based on the #pcs-cells)

fwnode_pcs_get() is provided to provide a specific PCS declared in
fwnode at index.

A simple xlate function is provided for simple single PCS
implementation, fwnode_pcs_simple_xlate.

A PCS provider on driver removal must call fwnode_pcs_del_provider()
to delete itself as a provider.

---
Second PCS handling in phylink:

We have the PCS problem for the only reason that in initial
implementation, we permitted way too much flexibility to MAC driver
and things started to deviate. At times we couldn't think SoC
would start to put PCS outside the MAC hence it was OK to assume
they would live in the same driver. With the introduction of
10g in more consumer devices, we are observing a rapid growth
of this pattern with multiple PCS external to MAC.

To put a stop on this, the only solution is to give back to phylink
control on PCS handling and enforce more robust supported interface
definition from both MAC and PCS side.

This series introduce handling of PCS in phylink and try to deprecate
.mac_select_pcs.

Phylink now might contain a linked list of available PCS and
those will be used for PCS selection on phylink_major_config.

MAC driver needs to define pcs_interfaces mask in phylink_config
for every interface that needs a dedicated PCS.

These PCS needs to be provided to phylink at phylink_create time
by setting the .fill_available_pcs and .num_possible_pcs in phylink_config.
Helpers to parse PCS from fwnode are provided
fwnode_phylink_pcs_count() that will return the count of PCS entries
described in the firmware node and fwnode_phylink_pcs_parse() that will
fill a preallocated array of PCS pointer with the actual available PCS
(ignoring the one that still needs to be probed).

phylink_create() will fill the internal PCS list with the passed
array of PCS. phylink_major_config and other user of .mac_select_pcs
are adapted to make use of this new PCS list.

The supported interface value is also moved internally to phylink
struct. This is to handle late removal and addition of PCS.
(the bonus effect to this is giving phylink a clear idea of what
is actually supported by the MAC and his constraint with PCS)

Phylink starts with the MAC interface modes that do not require a
dedicated PCS. It then adds the modes listed in pcs_interfaces that
are supported by an attached PCS.

PCS removal is supported by forcing a mac_config, refresh the
supported interfaces and run a phy_resolve().

PCS late addition is supported by introducing a global notifier
for PCS provider. If a phylink have the pcs_interfaces mask not
zero, it's registered to this notifier.

PCS provider will emit a global PCS add event to signal any
interface that a new PCS might be available.

The function will then check if the PCS is related to the MAC
fwnode and add it accordingly.

A user for this new implementation is provided as an Airoha PCS
driver. This was also tested downstream with the IPQ95xx QCOM SoC
and with the help of Daniel also on the various Mediatek MT7988
SoC with both SFP cage implementation and DSA attached.

Lots of tests were done with driver unbind/bind and with interface
up/down also by adding print to make sure major_config_fail gets
correctly triggered and reset once the PCS comes back.

The dedicated commits have longer description on the implementation
so it's suggested to also check there for additional info.

It's worth to mention that OpenWrt is currently using this on
Mediatek SoC and QCOM ipq807x/ipq60xx/ipq50xx and Airoha are
already ported in staging tree for testing.

Also realtek is using this and proved to correctly work.

---
Due to the introduction of Sashiko and the introduction of
the notifier, a major reorg of the different scenario and capabilities
parsing was needed. This is to make the bot happy (in theory, but
it never is) and try to improve the state of the code by
moving the capabilitis parsing to a centralized place trying to
address all the scenario in one place.

---

Changes v25:
- Better handle RCU sync for no PCS implementation
- Improve error message validation on create
- Add details for fill_available_pcs
- Return error for fwnode_phylink_pcs_count
- Better handle AUTONEG tracking and disable advertise
- Better handle SFP on PCS remove/add
- Protect access to pcs_state
- Improve example for fwnode_phylink_pcs_count
Changes v24:
- Rebase onto net-next
- Share PCS selection between validation, in-band capability queries
  and major configuration. Exclude modes that require a PCS from the
  supported interface mask until a matching PCS is attached, while
  allowing in-band ports to be created before their PCS is available.
- Use the common capability update path during creation and refresh.
  Preserve existing Base-T reporting for fixed links where possible,
  and fall back to other validated modes with the exact speed and duplex.
  Clear stale capabilities when validation fails.
- Refresh SFP cage capabilities on PCS list changes. Publish optical
  module capabilities only after successful configuration, preserve
  alternate usable interfaces when the active one disappears, and
  defer insertion only while a required PCS may still become available.
- Preserve explicit ethtool requests to re-enable advertisements for
  temporarily unavailable modes. Apply interface changes and retry
  failed configurations through resolve, and use the PHY's current
  interface during forced reconfiguration even while its link is down.
- Make the PCS provider header self-contained and clarify the consumer
  setup, PCS ownership and teardown rules in the documentation.
- On AN7581, run SerDes bring-up only when the interface changes and
  cache the new interface after successful bring-up. Force writes to
  clear pending USXGMII interrupt status, report link down for unknown
  10GBASE-R speed encodings, and correct the TXPLL SSC delta fields
  and the two-lane JCPLL LDO field mask.
v23: https://lore.kernel.org/r/20261129230558.612526-1-ansuelsmth@gmail.com/

Changes v23:
- Rebase onto net-next at 8b5aba6d328e.
- Wait for RCU readers on teardown even if the active PCS
  was already cleared. Share PCS attachment and teardown helpers and
  serialize ownership changes across phylink instances.
- Validate pcs_interfaces, num_possible_pcs and fill_available_pcs
  together in phylink_create(). Limit PCS additions to the supported
  interface mask to modes selected by pcs_interfaces.
- Track provider ownership on first lookup, require stable PCS instances
  from the xlate callback, use unsigned reference indexes and document
  lookup errors, RTNL requirements and provider resource lifetime.
- Drop the saved phylink firmware node and fwnode_pcs_get_from_provider().
  Rescan with fill_available_pcs() on provider add and remove. Serialize
  list updates with initialization and teardown, and detach departing
  PCS synchronously even when a rescan fails.
- Move PCS list and interface helpers into the initial PCS patch. Put
  in-band capability queries and initial major configuration under the
  state mutex, and validate an attached PHY with its mutex taken first.
- Add deferred SFP insertion and retry optical module insertion when a
  PCS becomes available.
- Retain raw SFP capabilities and EEPROM limits during recalculation.
  Clear cached capabilities after failed insertion, invalidate stale
  modes after PCS removal and check a replacement PCS's in-band
  autonegotiation mode. Reconfigure when the SFP signal returns after
  losing the PCS while the signal was down.
- Track user pause restrictions on links without a PHY. With a PHY,
  revalidate phylib's current advertisement, retain pause changes across
  PHY speed down and speed up, and complete EEE clock setup before
  publishing PHY-derived state.
- Update the PCS documentation for rescans, deferred insertion and
  advertisement ownership. Update commit descriptions, local variable
  ordering and networking comment formatting.
v22: https://lore.kernel.org/r/20261117123956.11981-1-ansuelsmth@gmail.com/

Changes v22:
- Rebase on top of net-next (no idea why patchwork reported failed to apply...)
Changes v21:
- Add fixes tag for the RCU patch
- Preserve user-disabled ethtool advertising during capability
  updates and SFP interface selection.
- Add additional kconfig select for Airoha PCS and Airoha Ethernet
- Fix wrong rcu_assign_pointer NULL in RCU patch
- Use "pcs-handle-names" as already defined (instead of "pcs-names")
- Skip phylink_pcs_disable if already disabled
- Skip phylink_major_config if phylink disabled
- Better handle capabilites from phylink_parse_mode and phylink_parse_fixedlink
- Set link_failed on late attach so that resolve is triggered 2 times
- Improve description of fwnode_pcs_get_from_provider()
- Improve capabilities tracking for PHY and SFP scenario
- Add variant for __phy_get_rate_matching
Changes v20:
- Fix double declaration error in Documentation
- Drop mutex from patch 8 for validate_mac_and_pcs
- Correctly use non lock version in __phylink_validate
Changes v19:
- Rebase on top of net-next
- RCU protect phylink from pcs struct
- Fix dead-lock on phylink_validate
- Handle possible PCS provider returning NULL (protective coding)
- Improve capabilities handling refresh
Changes v18:
- Improve handling on late PCS addition
- Fix wrong comment on airoha PCS driver
- Rebase on top of net-next
Changes v17:
- Rebase on top of net-next
- Add Review tag for DT patch
- Recalculate capabilities on late removal/attach
Changes v16:
- Rebase on top of net-next
- Add Tested-by tag
- Add ACK for airoha ethernet patch + nit fix
Changes v15:
- Rebase on top of net-next
- Fix Coccicheck  warning
Changes v14:
- Fix deadlock when fill_available_pcs fails
- Move notifier and fill down after resolve disable bit is set
- Fix kconfig description
Changes v13:
- Fix regression in fwnode_pcs_get_from_pcsspec from v12
- Fix reverse lock for phy_lock and state_mutex
- Better handle lock in phylink_validate_mac_and_pcs and inband
- Fix wrong pointer to fwnode_pcs_add_provider notifier
- Fix compilation error for new C type in pcs_provider_notify
Changes v12:
- Fix kdoc for function
- Rework PCS provider add and delete to be provider driven (instead of
  relaying on scan of fwnode every time) (this also handle
  multi PCS scenario)
- Even further rework state mutex locking for concurrent pcs list
- Restore MAC supported_interfaces validation in phylink_create()
  wrongly dropped.
- Use get/put for fwnode reference
- Fix possible unment depndency for FWNODE_PCS
- Fix almost impossible problem for PCS calibration
- Hold rtnl with PCS deletion
Changes v11:
- Rework PCS release to notifier way (fix race as pointed out by bot)
- Add Ack from Lorenzo for Airoha Ethernet driver
- Introduce devm variant for pcs_provider_add
- Better support firmware node reference for PCS late attach
- Better protect list iteration with state mutex
- Minor fixup to airoha pcs driver (flow control fixup)
- Rebase on top of net-next
Changes v10:
- Minor code cleanup and fixes as suggested by bot
- Drop devlink patch
- Add reviewed by tag
- Configure old_link_state on PCS release
- Unlink PCS on error in phylink_create()
- Use list_add_tail
- Fix typo in Airoha PCS driver
- Update phylink migration guide
- Better handle late PCS attach (idempotent function and
  add unser state_mutex)
- Use dedicated lock in Airoha ethernet driver
Changes v9:
- Rebase on top of net-next/main
- Drop early verification of supported_interface
  (it can also be provided by get_capabilites MAC OP)
Changes v8:
- Back to RFC (net-next closed)
- Address additional bug reported by Sashiko bot
  - Better handle priv interface for Airoha PCS driver
  - Better handle locking for modifying the PCS list in
    phylink code
  - Improve fwnode_phylink_pcs_parse() parsing on -ENOENT
  - Better handle error condition in phylink_create()
  - Turn down the link when current PCS is released
- Fix compilation warning caused by copy paste error
Changes v7:
- Address all the bug from the Sashiko bot
- Rename .num_available_pcs to .num_possible_pcs
- Link PCS in phylink_create()
- Correctly unregister the notifier on phylink_destroy()
- Introduce fwnode_phylink_pcs_count()
- Better handle locking in phylink for PCS handling
- Better handle unavailable PCS at phylink_create() time
- Improve Documentation file
- Other minor fixes to address suggestion from bot
- Rebase on top of net-next
Changes v6:
- Rebase on top of net-next
- Add Documentation files
- Add fw_devlink patch
- Fix some comments typo
- Rework the airoha_eth.c implementation with new multi serdes code
- Extend PCS code with PCIe and USB support
- Align schema to new property
Changes v5:
- Rebase on top of net-next
- Use the new force_major_config
- Reword some comments and commit description
- Return -ENODEV instead of -EPROBE_DEFER to perevent race condition
- Drop phy_interface_copy patch (Russell pushed an equivalent version)
Changes v4:
- Move patch 0002 phy_interface_copy to 0002 (fix bisectability
  problem)
- Address review from Lorenzo for Airoha ethernet driver
- Fix kdoc error with missing Return (actually missing : before Return)
- Fix UNMET dependency reported error for CONFIG_FWNODE_PCS
- Revert to pcs.c instead of core.c (due to name conflict with other kmod)
- Fix clang compilation error for Airoha PCS driver
- Add missing inline function to pcs.h function
Changes v3:
- Out of RFC
- Fix various spelling mistake
- Drop circular dependency patch
- Complete Airoha Ethernet phylink integration
- Introduce .pcs_link_down PCS OP
Changes v2:
- Switch to fwnode
- Implement PCS provider notifier
- Better split changes
- Move supported_interfaces to phylink
- Add circular dependency patch
- Rework handling with indirect addition/removal and
  trigger of phylink_resolve()

Christian Marangi (15):
  net: phylink: make PCS phylink instance access RCU protected
  net: phylink: keep and use MAC supported_interfaces in phylink struct
  net: phylink: introduce internal phylink PCS handling
  net: pcs: implement Firmware node support for PCS driver
  net: phylink: make phylink_validate state locked
  net: phylink: add capabilities helpers and track modified advertising
  net: sfp: support deferred module insertion
  net: phylink: support PCS provider release
  net: phylink: support late PCS provider attach
  net: Document PCS subsystem
  MAINTAINERS: add myself as PCS subsystem maintainer
  net: phylink: add .pcs_link_down PCS OP
  dt-bindings: net: pcs: Document support for Airoha Ethernet PCS
  net: pcs: airoha: add PCS driver for Airoha AN7581 SoC
  net: airoha: add phylink support

 .../bindings/net/pcs/airoha,pcs.yaml          |  261 ++
 Documentation/networking/index.rst            |    1 +
 Documentation/networking/pcs.rst              |  265 +++
 Documentation/networking/sfp-phylink.rst      |   44 +-
 MAINTAINERS                                   |    9 +
 drivers/net/ethernet/airoha/Kconfig           |    2 +
 drivers/net/ethernet/airoha/airoha_eth.c      |  203 +-
 drivers/net/ethernet/airoha/airoha_eth.h      |    5 +
 drivers/net/ethernet/airoha/airoha_regs.h     |   12 +
 drivers/net/pcs/Kconfig                       |    8 +
 drivers/net/pcs/Makefile                      |    3 +
 drivers/net/pcs/airoha/Kconfig                |   17 +
 drivers/net/pcs/airoha/Makefile               |    7 +
 drivers/net/pcs/airoha/pcs-airoha-common.c    | 1323 +++++++++++
 drivers/net/pcs/airoha/pcs-airoha.h           | 1311 ++++++++++
 drivers/net/pcs/airoha/pcs-an7581.c           | 2115 +++++++++++++++++
 drivers/net/pcs/pcs.c                         |  317 +++
 drivers/net/phy/phy-internal.h                |   22 +
 drivers/net/phy/phy.c                         |   11 +-
 drivers/net/phy/phy_device.c                  |    8 +-
 drivers/net/phy/phylink.c                     | 2037 ++++++++++++----
 drivers/net/phy/sfp-bus.c                     |   16 +
 drivers/net/phy/sfp.c                         |   17 +
 drivers/net/phy/sfp.h                         |    1 +
 include/linux/pcs/pcs-provider.h              |   92 +
 include/linux/pcs/pcs.h                       |  144 ++
 include/linux/phylink.h                       |   37 +-
 include/linux/sfp.h                           |   10 +-
 28 files changed, 7745 insertions(+), 553 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
 create mode 100644 Documentation/networking/pcs.rst
 create mode 100644 drivers/net/pcs/airoha/Kconfig
 create mode 100644 drivers/net/pcs/airoha/Makefile
 create mode 100644 drivers/net/pcs/airoha/pcs-airoha-common.c
 create mode 100644 drivers/net/pcs/airoha/pcs-airoha.h
 create mode 100644 drivers/net/pcs/airoha/pcs-an7581.c
 create mode 100644 drivers/net/pcs/pcs.c
 create mode 100644 drivers/net/phy/phy-internal.h
 create mode 100644 include/linux/pcs/pcs-provider.h
 create mode 100644 include/linux/pcs/pcs.h

-- 
2.55.0

