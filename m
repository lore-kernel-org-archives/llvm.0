Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937331;
	b=NE+UQvAy293JMbn0vL9Rp9idYIImZ5Krv5wM3c3QZC9Hda+CBES2mwXqnyuVe/duC/DH
	 MNR6HPj+kcLVoh4b/26nO0DtqnCRKnzAOcv4NJUkyJ7i564FCu/2YzSiOvjQsqXym/dW6
	 m/YUWktyfgaTAt3IVbAqGbQi7E6S23q7KkfnmzzIAC9QjhGOM9b/7FVoWVdcUYXuZoNrU
	 xqF+K2RC1u00+XCJGUckTojUButkQGvSG3555FdkdL/UUz9524/pVGeGWebB/yVH+sbOx
	 1FJAW47XUsDnLlZ34JpSQ7Gwei5b2q2VowUxIpB4XD13J2gfGDHWkelYDNqW+3jKR9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937331;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rGJ8R4mxhYhcm1QvWBGHHvTtgCLZfkqX9BN2CXDFYD0=;
	b=oRHb8Nmn+AjX6n9g9wZRLT9BTrh6ENVRGlHzW5nQXienQAzhR0qG7ks170E0zBsxpQV/
	 YoRrfkHGuM+9BxGEwcxGSk8+aJuwMUnCT0xfTEULn2fLwleVd1cZPiMmBgR49yy+CR6vz
	 uJZpvL+VxgmDyz6zhckxd/BtNUtu9PA1TPHxJ0Hll1KvHefXq1iJ25XI/AhL8E/IlNtBB
	 SWwYv0mb4v07nDIwPk41r1Y4ml+mHo4aWz26pwR9ZeILl8OBoZBoGQh/qotJlWoVG2cL8
	 8QKBxM9xgABgtbHRE9yU6HbutXkR+4Ncg49oJBIHnTbL04ugGDeiLQUf6S20wsi4Ntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mktRuqMt;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E9C606A325;
	Thu, 10 Dec 2026 21:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E9C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mktRuqMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796937332; x=1828473332;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rGJ8R4mxhYhcm1QvWBGHHvTtgCLZfkqX9BN2CXDFYD0=;
  b=mktRuqMtSfgST7rw5+wVKoXiQfwwo/ro4IE3u0TdV1ZBNnIrFksDUJDU
   vaboopM6wodESnZtwwx0/vhVdSu5/PfFXvwxXImz94N2RKhPRocYIQsJC
   nu/sU61uQEBNCcrPWvXmpiMulznNOTVIgAQvhRhuFuJjQVtoIOzzTyR13
   BtEab++WtStvmKkHgTxUrOqxlBxcIK9l4lLQTy7Yewuic4C2KxoSfUlvA
   NyD3JwaJeuuAyTeRhWzT+GTAtTIsitAvzOj2Ca6IjHgqZ+LBed4Fc1Ztx
   emoc6zm3LDtXTxkPU8gaD9OnwkbMFyZ4Ds/otJBBWFeMHxfH5VqQvogrT
   Q==;
X-CSE-ConnectionGUID: WA/m6OTXRLqD68+vluTGew==
X-CSE-MsgGUID: iQWmrLrWSVqEX2ftmewXAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5829455"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5829455"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 13:15:31 -0800
X-CSE-ConnectionGUID: II9vtFTpTvOCeYrzF5fG3A==
X-CSE-MsgGUID: 3Jnndw7vS++3Vb+UAxFx4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15851490"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 10 Dec 2026 13:15:26 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xblU3-000000007Il-3RdN;
	Thu, 10 Dec 2026 21:15:23 +0000
Date: Fri, 11 Dec 2026 05:15:13 +0800
From: kernel test robot <lkp@intel.com>
To: pip-izony <eeodqql09@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Jameson Thies <jthies@google.com>,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	Johan Hovold <johan@kernel.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>,
	Prashant Malani <pmalani@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Kyungtae Kim <Kyungtae.Kim@dartmouth.edu>,
	Seungjin Bae <eeodqql09@gmail.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Use the Swap to DFP/UFP bits for the
 data role capability
Message-ID: <20261211050429.LCFLVIm2-lkp@intel.com>
References: <20261210080721.219855-3-eeodqql09@gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210080721.219855-3-eeodqql09@gmail.com>

Hi pip-izony,

kernel test robot noticed the following build errors:

[auto build test ERROR on usb/usb-testing]
[also build test ERROR on usb/usb-next usb/usb-linus linus/master v7.4-rc6 next-20261210]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/pip-izony/usb-typec-ucsi-Use-the-Swap-to-DFP-UFP-bits-for-the-data-role-capability/20261210-030723
base:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing
patch link:    https://lore.kernel.org/r/20261210080721.219855-3-eeodqql09%40gmail.com
patch subject: [PATCH] usb: typec: ucsi: Use the Swap to DFP/UFP bits for the data role capability
config: x86_64-buildonly-randconfig-1003-20261210 (https://download.01.org/0day-ci/archive/20261211/20261211050429.LCFLVIm2-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211050429.LCFLVIm2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211050429.LCFLVIm2-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/usb/typec/ucsi/ucsi.c:1874:15: error: use of undeclared identifier 'UCSI_CONCAP_SWAP_TO_UFP'
    1874 |                 cap->data = UCSI_CONCAP(con, SWAP_TO_UFP) ?
         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/typec/ucsi/ucsi.h:455:35: note: expanded from macro 'UCSI_CONCAP'
     455 |         ucsi_bitfield_read((_con_)->cap, UCSI_CONCAP_##_field_, (_con_)->ucsi->version)
         |                                          ^~~~~~~~~~~~~~~~~~~~~
   <scratch space>:127:1: note: expanded from here
     127 | UCSI_CONCAP_SWAP_TO_UFP
         | ^~~~~~~~~~~~~~~~~~~~~~~
>> drivers/usb/typec/ucsi/ucsi.c:1877:15: error: use of undeclared identifier 'UCSI_CONCAP_SWAP_TO_DFP'
    1877 |                 cap->data = UCSI_CONCAP(con, SWAP_TO_DFP) ?
         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/typec/ucsi/ucsi.h:455:35: note: expanded from macro 'UCSI_CONCAP'
     455 |         ucsi_bitfield_read((_con_)->cap, UCSI_CONCAP_##_field_, (_con_)->ucsi->version)
         |                                          ^~~~~~~~~~~~~~~~~~~~~
   <scratch space>:149:1: note: expanded from here
     149 | UCSI_CONCAP_SWAP_TO_DFP
         | ^~~~~~~~~~~~~~~~~~~~~~~
   2 errors generated.


vim +/UCSI_CONCAP_SWAP_TO_UFP +1874 drivers/usb/typec/ucsi/ucsi.c

  1829	
  1830	static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
  1831	{
  1832		struct typec_capability *cap = &con->typec_cap;
  1833		enum typec_accessory *accessory = cap->accessory;
  1834		enum usb_role u_role = USB_ROLE_NONE;
  1835		u64 command;
  1836		char *name;
  1837		int ret;
  1838	
  1839		name = kasprintf(GFP_KERNEL, "%s-con%d", dev_name(ucsi->dev), con->num);
  1840		if (!name)
  1841			return -ENOMEM;
  1842	
  1843		con->wq = create_singlethread_workqueue(name);
  1844		kfree(name);
  1845		if (!con->wq)
  1846			return -ENOMEM;
  1847	
  1848		INIT_WORK(&con->work, ucsi_handle_connector_change);
  1849		init_completion(&con->complete);
  1850		mutex_init(&con->lock);
  1851		lockdep_set_class(&con->lock, &con->lock_key);
  1852		INIT_LIST_HEAD(&con->partner_tasks);
  1853		con->ucsi = ucsi;
  1854	
  1855		cap->fwnode = ucsi_find_fwnode(con);
  1856		con->usb_role_sw = fwnode_usb_role_switch_get(cap->fwnode);
  1857		if (IS_ERR(con->usb_role_sw))
  1858			return dev_err_probe(ucsi->dev, PTR_ERR(con->usb_role_sw),
  1859				"con%d: failed to get usb role switch\n", con->num);
  1860	
  1861		/* Delay other interactions with the con until registration is complete */
  1862		mutex_lock(&con->lock);
  1863	
  1864		/* Get connector capability */
  1865		command = UCSI_GET_CONNECTOR_CAPABILITY;
  1866		command |= UCSI_CONNECTOR_NUMBER(con->num);
  1867		ret = ucsi_send_command(ucsi, command, &con->cap, sizeof(con->cap));
  1868		if (ret < 0)
  1869			goto out_unlock;
  1870	
  1871		if (UCSI_CONCAP(con, OPMODE_DRP))
  1872			cap->data = TYPEC_PORT_DRD;
  1873		else if (UCSI_CONCAP(con, OPMODE_DFP))
> 1874			cap->data = UCSI_CONCAP(con, SWAP_TO_UFP) ?
  1875				    TYPEC_PORT_DRD : TYPEC_PORT_DFP;
  1876		else if (UCSI_CONCAP(con, OPMODE_UFP))
> 1877			cap->data = UCSI_CONCAP(con, SWAP_TO_DFP) ?
  1878				    TYPEC_PORT_DRD : TYPEC_PORT_UFP;
  1879	
  1880		if (UCSI_CONCAP(con, PROVIDER) && UCSI_CONCAP(con, CONSUMER))
  1881			cap->type = TYPEC_PORT_DRP;
  1882		else if (UCSI_CONCAP(con, PROVIDER))
  1883			cap->type = TYPEC_PORT_SRC;
  1884		else if (UCSI_CONCAP(con, CONSUMER))
  1885			cap->type = TYPEC_PORT_SNK;
  1886	
  1887		cap->revision = ucsi->cap.typec_version;
  1888		cap->pd_revision = ucsi->cap.pd_version;
  1889		cap->svdm_version = SVDM_VER_2_0;
  1890		cap->prefer_role = TYPEC_NO_PREFERRED_ROLE;
  1891	
  1892		if (UCSI_CONCAP(con, OPMODE_AUDIO_ACCESSORY))
  1893			*accessory++ = TYPEC_ACCESSORY_AUDIO;
  1894		if (UCSI_CONCAP(con, OPMODE_DEBUG_ACCESSORY))
  1895			*accessory = TYPEC_ACCESSORY_DEBUG;
  1896	
  1897		if (UCSI_CONCAP_USB2_SUPPORT(con))
  1898			cap->usb_capability |= USB_CAPABILITY_USB2;
  1899		if (UCSI_CONCAP_USB3_SUPPORT(con))
  1900			cap->usb_capability |= USB_CAPABILITY_USB3;
  1901		if (UCSI_CONCAP_USB4_SUPPORT(con))
  1902			cap->usb_capability |= USB_CAPABILITY_USB4;
  1903	
  1904		cap->driver_data = con;
  1905		cap->ops = &ucsi_ops;
  1906		cap->no_mode_control = !(con->ucsi->cap.features & UCSI_CAP_ALT_MODE_OVERRIDE);
  1907	
  1908		if (ucsi->version >= UCSI_VERSION_2_0)
  1909			con->typec_cap.orientation_aware = true;
  1910	
  1911		if (ucsi->ops->update_connector)
  1912			ucsi->ops->update_connector(con);
  1913	
  1914		ret = ucsi_register_port_psy(con);
  1915		if (ret)
  1916			goto out;
  1917	
  1918		/* Register the connector */
  1919		con->port = typec_register_port(ucsi->dev, cap);
  1920		if (IS_ERR(con->port)) {
  1921			ret = PTR_ERR(con->port);
  1922			goto out;
  1923		}
  1924	
  1925		if (!(ucsi->quirks & UCSI_DELAY_DEVICE_PDOS))
  1926			ucsi_register_device_pdos(con);
  1927	
  1928		/* Alternate modes */
  1929		ret = ucsi_register_altmodes(con, UCSI_RECIPIENT_CON);
  1930		if (ret) {
  1931			dev_err(ucsi->dev, "con%d: failed to register alt modes\n",
  1932				con->num);
  1933			goto out;
  1934		}
  1935	
  1936		/* Get the status */
  1937		ret = ucsi_get_connector_status(con, false);
  1938		if (ret) {
  1939			dev_err(ucsi->dev, "con%d: failed to get status\n", con->num);
  1940			goto out;
  1941		}
  1942	
  1943		if (ucsi->ops->connector_status)
  1944			ucsi->ops->connector_status(con);
  1945	
  1946		switch (UCSI_CONSTAT(con, PARTNER_TYPE)) {
  1947		case UCSI_CONSTAT_PARTNER_TYPE_UFP:
  1948		case UCSI_CONSTAT_PARTNER_TYPE_CABLE_AND_UFP:
  1949			u_role = USB_ROLE_HOST;
  1950			fallthrough;
  1951		case UCSI_CONSTAT_PARTNER_TYPE_CABLE:
  1952			typec_set_data_role(con->port, TYPEC_HOST);
  1953			break;
  1954		case UCSI_CONSTAT_PARTNER_TYPE_DFP:
  1955			u_role = USB_ROLE_DEVICE;
  1956			typec_set_data_role(con->port, TYPEC_DEVICE);
  1957			break;
  1958		default:
  1959			break;
  1960		}
  1961	
  1962		/* Check if there is already something connected */
  1963		if (UCSI_CONSTAT(con, CONNECTED)) {
  1964			typec_set_pwr_role(con->port, UCSI_CONSTAT(con, PWR_DIR));
  1965			ucsi_register_partner(con);
  1966			ucsi_pwr_opmode_change(con);
  1967			ucsi_orientation(con);
  1968			ucsi_port_psy_changed(con);
  1969			if (con->ucsi->cap.features & UCSI_CAP_GET_PD_MESSAGE)
  1970				ucsi_get_partner_identity(con);
  1971			if (con->ucsi->cap.features & UCSI_CAP_CABLE_DETAILS)
  1972				ucsi_check_cable(con);
  1973		}
  1974	
  1975		/* Only notify USB controller if partner supports USB data */
  1976		if (!(UCSI_CONSTAT(con, PARTNER_FLAG_USB)))
  1977			u_role = USB_ROLE_NONE;
  1978	
  1979		ret = usb_role_switch_set_role(con->usb_role_sw, u_role);
  1980		if (ret) {
  1981			dev_err(ucsi->dev, "con:%d: failed to set usb role:%d\n",
  1982				con->num, u_role);
  1983			ret = 0;
  1984		}
  1985	
  1986		if (con->partner && UCSI_CONSTAT(con, PWR_OPMODE) == UCSI_CONSTAT_PWR_OPMODE_PD) {
  1987			ucsi_register_device_pdos(con);
  1988			ucsi_get_src_pdos(con);
  1989			ucsi_check_altmodes(con);
  1990			ucsi_check_connector_capability(con);
  1991		}
  1992	
  1993		trace_ucsi_register_port(con->num, con);
  1994	
  1995	out:
  1996		fwnode_handle_put(cap->fwnode);
  1997	out_unlock:
  1998		mutex_unlock(&con->lock);
  1999	
  2000		if (ret && con->wq) {
  2001			destroy_workqueue(con->wq);
  2002			con->wq = NULL;
  2003		}
  2004	
  2005		return ret;
  2006	}
  2007	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
