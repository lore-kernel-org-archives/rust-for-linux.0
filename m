Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787129;
	b=YEbOwSOZKLQo6LC4f9UnMUc5brUrQRzWcpTv4h3aMmbilSuLGSo5n4E73/3mq0VMe7Bl
	 zDwrY2jpVk0/tPEbD834aqv+vjHuACJRibrtyBVJT0F6CyBE6KXUKFilrRbuu4f74kH/S
	 YJxK7Hhjxowh7FZAHSfcEXqPZl2hVWU7ElfNI11W2XLPKzvt7+JTx1aWdBW4hNrBVOB36
	 jLFiX+1v4zwFMn+6EACMJKSW/NmOGFvbVyTDSIalGCEvi0EvRv+byXFmqalZAc5mcUHUu
	 1cgLGjt9bHAsCVTVQsOGpVZ36oTWNHz5+qaZvZ93EBXp4lRW9+7HQ6uaQm9Z5F47MzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787129;
	h=Received:DKIM-Signature:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:Mime-Version:Content-Transfer-Encoding:X-Mailer:X-TUID;
	bh=KN7CZ5aq4fxiaDdddCtmkl5X08gazqmLOdjgOOZntM0=;
	b=3u4NohIBvZb2OqTjbAGwH5ZbnWSmdpMvf2+8sZIkTlLLktIXi6H8sCmgr3STqC+01Suz
	 YIFAjOQBF1+WHa/T5KKq6Di44qFdJSahphWWZY6T1I47ZP1PcEszX+amj7wlWCOGSzZxm
	 hgfnU2nffXekv7VwtsVhC26tgyydGqdqKLFA1YAHyBstP3aBC8zOKYqxmq/jMSkKwzani
	 ZNEkq6kZVRcZv/ovv2wYWkF6DvuPabTPmH06mwRVaEI1OO3R14xrRV8H7eEixk9s2e/Cp
	 KkUP0DhGc03WrgrJNpi+p/s8m3M/XxxwSk4OZv38sUJORrV2Iwp9Wxk9sx/h+TnvS8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sa3/UmcA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AB8606A32F;
	Sun, 20 Dec 2026 17:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sa3/UmcA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE99E1F000D9;
	Sun, 20 Dec 2026 17:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787128;
	bh=KN7CZ5aq4fxiaDdddCtmkl5X08gazqmLOdjgOOZntM0=;
	h=Date:Cc:To:From:Subject;
	b=Sa3/UmcAh2mwv3OjBQAJcnEAcnSPiwCi0Zxkj5YNPCDhmuQOrsFHXs0mLT+1NeLsb
	 rW5G4U9k09HnpswK+TaFGlxSb9+8N+4zMV1t6sfd54mNCWvmrnlrAL3+BIE7GtSV18
	 zluh2yOn+8sDnR4io7DOewmJ7o8zaobW+UJfwSvLpHimyvV16gegdL0z4RnlVe/y4I
	 vlEP/6rs6uhS2EsRrVVxFJiAj+hOCWvlX94j6HOVTK0FBAkYbVREKkUbNsCvm1doIJ
	 P9UmcSw3SYQio/qkbLl4QtciP0svvrTY5xfmWmyAH6++lZTt3654ZHFGBWecoXZJpZ
	 bwHch9ffzvIfw==
Content-Type: text/plain; charset=UTF-8
Date: Sun, 20 Dec 2026 18:18:45 +0100
Message-Id: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Saravana Kannan"
 <saravanak@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>,
 <driver-core@lists.linux.dev>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: [GIT PULL] Driver core changes for 7.5-rc1
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.22.0
X-TUID: PvvPk5JFP2uC

Hi Linus,

Please pull these driver-core changes.

All commits have been in linux-next; there is one trivial import conflict w=
ith
the DRM tree and a more subtle conflict with the TTY tree.

As of today, the resolution of the TTY conflict in linux-next seems incorre=
ct.
I've reported this in [1]; please also find a test merge with the correct
resolution in [2].

A signed tag for the Rust PCI SR-IOV changes has been shared with other tre=
es.

Thanks,
Danilo

[1] https://lore.kernel.org/linux-next/DNPPLVQ5T61Y.15HGFYJZT0NGA@kernel.or=
g/
[2] https://git.kernel.org/pub/scm/linux/kernel/git/dakr/linux.git/log/?h=
=3Ddriver-core-tty-7.5-rc1

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3=
:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git=
 tags/driver-core-7.5-rc1

for you to fetch changes up to 35eaa53af173f9a52366eecf53205906e6e7415c:

  device property: Fix fwnode_name_eq() for empty node names (2026-12-17 23=
:00:17 +0100)

----------------------------------------------------------------
Driver core changes for 7.5-rc1

- compiler attributes:

  - Add __must_init attribute to diagnose missing field initializers;
    teach checkpatch, kernel-doc and Sphinx to recognize __must_init

  - Apply __must_init to bus and class names, the probe and id_table
    fields of struct auxiliary_driver and the mandatory firmware
    upload callbacks

- core:

  - Prevent concurrent deferred probes from triggering each other
    in a loop and delaying boot

  - Synchronize bus_remove_driver() with dev_driver_uevent() so the
    driver stays alive while its name is read

  - In device_add(), free the location data copied from ACPI _PLD
    if creating the physical_location sysfs group fails

  - Fix a firmware node reference leak when
    platform_device_register_full() fails

- device links:

  - Fix a use-after-free when a supplier is removed while its
    sync_state() call is deferred

  - Prevent driver cleanup from corrupting the list of pending
    sync_state() calls while it is being flushed

  - In fw_devlink, prefer the supplier's firmware node name over
    its device name when reporting a pending sync_state() call

- driver_override:

  - Require drivers to opt in to matching via driver_override to avoid
    crashes when drivers are forced to probe unsupported hardware

  - Add the allow_driver_override boot parameter to permit overrides
    for drivers that have not opted in; taint the kernel and the driver
    module on such matches

  - Preserve untainted overrides for VFIO drivers, four UIO drivers,
    PCI stub drivers, spidev, rpmsg control and name service, s390 I/O
    subchannels, i.MX SCU clocks, Qualcomm SLIMbus NGD and Samsung I2S

- fwnode:

  - Fix a reference count underflow on device removal when a
    software node was attached with set_secondary_fwnode()
    after device_add()

  - Keep parent software nodes alive until their children are released,
    even if child registration fails

  - Fix use-after-free bugs in software node cleanup on platform device
    release and I2C client removal

  - Make device_remove_software_node() ignore primary nodes

  - Warn if setting a platform device's firmware node could discard
    a secondary node

- kobject:

  - Require explicit initialization of kobj_type::release; of the 23
    sites that now specify .release =3D NULL, 20 carry lifetime FIXMEs
    and three document why the storage outlives the kobject

  - Fix use-after-free bugs in DLM, UBIFS and amdkfd when kobject
    release is delayed

  - Add missing release callbacks to free dynamically allocated
    kobjects on powerpc, SH and Xen

  - Move the .release assignment from cpufreq_dbs_governor_init()
    into the ondemand and conservative governor definitions

- string helpers:

  - Add streq() for string equality and strprefix() for prefix
    matching, with KUnit tests for both. Unlike str_has_prefix(),
    strprefix() returns a pointer past the prefix or NULL.

  - Use strprefix() in fwnode_name_eq() so nodes with empty names,
    such as the OF root node, no longer match every name

- misc:

  - On the auxiliary bus, clear the IRQ sysfs directory state on
    unbind so the directory can be recreated on rebind

  - In devcoredump, fix a double free of the dump data and an extra
    module_put() if device_add() fails for the temporary devcdN device

  - Clarify how debugfs return values differ between builds without
    debugfs and kernels booted with debugfs=3Doff

  - Document attribute container return values and correct devres and
    software node kernel-doc

- Rust:

  - Driver:

    - Remove unbind() from the PCI, platform, auxiliary, serdev and I2C
      driver traits and disconnect() from the USB driver trait. Drivers
      can retain device references and resources in their private data
      and perform teardown in Drop (or PinnedDrop).

    - Remove unsound TryFrom conversions that let PCI and platform
      device references outlive the original device reference

    - Prevent Devres::access() from returning revoked data when the
      same device is rebound after a failed probe or unbind

  - I/O:

    - Expose register array index bounds to the compiler to fix a
      Tyr link failure on 32-bit ARM

  - PCI:

    - Let PCI drivers opt in to matching via driver_override

    - Add override-only device IDs with VFIO module aliases so
      userspace can find the VFIO driver for a PCI device

    - Let PCI drivers manage DMA ownership without the PCI core
      claiming the default DMA domain

    - Add callbacks for reset preparation, reset completion and
      error detection

    - Expose the PCI domain number for bound devices

    - Add helpers for VFIO to check that the bound PCI driver manages
      DMA and has no sriov_configure() callback

    - SR-IOV:

      - Introduce SR-IOV configuration for Rust PCI drivers with
        callbacks to enable and disable VFs on writes to sriov_numvfs

      - Let VF drivers borrow typed data registered by their PF driver.
        On PF unbind, pci::VfRegistration disables SR-IOV and waits for
        all VFs on that PF to be removed before releasing the data.

      - Let drivers identify VFs, query the number of enabled VFs and
        look up a VF's index within its PF

      - Add a PF/VF driver sample showing how a VF can use the shared
        data to submit a request to its PF

  - Scatterlist:

    - Fix a dangling pointer when moving an owned scatter-gather table

    - Tie owned tables and their DMA mappings to the device's bound
      lifetime and let the mapping own the raw table, eliminating the
      self-reference and the need for pinning

    - Simplify in-place firmware initialization in nova-core and
      construct DMA sample driver data by value

  - VFIO:

    - Introduce vfio::Device and type states for callback contexts
      as a basis for generic VFIO driver support

    - Introduce a VFIO class device abstraction for PCI variant
      drivers in vfio::pci; RegistrationData can borrow resources
      tied to the PCI binding; OpenData can borrow from
      RegistrationData and is shared from the first successful
      open to the last close.

  - Misc:

    - In uaccess, let UserSliceReader and UserSliceWriter limit the
      remaining transfer size and query the current user pointer;
      add UserSliceWriter::skip() to advance without writing

    - In mm, expose the VMA size and page offset through VmaRef so
      drivers can check mapping bounds

----------------------------------------------------------------
Alejandro Colomar (4):
      string: Add streq()
      string: Add strprefix()
      string: Document corner-case misbehavior in str_has_prefix() for empt=
y prefix
      device property: Fix fwnode_name_eq() for empty node names

Alex Williamson (3):
      s390/vfio: Allow untainted use of driver_override
      PCI: Allow untainted driver_override for PCI stub drivers
      vfio: Allow untainted use of driver_override

Alice Ryhl (2):
      rust: devres: check that data is still valid in Devres::access()
      rust: io: register: assert RegisterArrayLoc index bound in offset()

Amir Tzin (1):
      driver core: auxiliary bus: Fix IRQ sysfs directory cleanup

Atanas Kunchev (1):
      driver core: attribute_container: document return values

Bartosz Golaszewski (4):
      driver core: provide a test-and-clear device flag accessor
      driver core: provide new device flag - DEV_FLAG_SWNODE_NOTIFIED
      software node: fix unbalanced reference counting
      software node: make swnodes hold their own references on parents

Danilo Krummrich (21):
      Merge tag 'v7.4-rc2' into driver-core-next
      Merge tag 'v7.4-rc3' into driver-core-next
      rust: scatterlist: tie owned tables to the device's bound lifetime
      Merge patch series "Add __must_init and require explicit kobj_type::r=
elease"
      rust: pci: add VFIO override device IDs
      rust: pci: expose the VF index within its PF
      rust: pci: allow drivers to manage DMA ownership
      samples: rust_dma: construct driver data by value
      gpu: nova-core: use Init for firmware initialization
      Merge tag 'pci-sriov-7.5-rc1' into driver-core-next
      Merge patch series "driver core: Disable driver overriding by default=
"
      rust: pci: remove the unbind() callback
      rust: platform: remove the unbind() callback
      rust: auxiliary: remove the unbind() callback
      rust: serdev: remove the unbind() callback
      rust: i2c: remove the unbind() callback
      rust: usb: remove the disconnect() callback
      rust: driver: document teardown through destructors
      Merge patch series "rust: treewide: remove driver unbind callbacks"
      rust: pci: let drivers opt in to driver_override
      rust: vfio: add PCI variant driver abstractions

Dmitry Torokhov (1):
      driver core: fix race between bus_remove_driver() and dev_driver_ueve=
nt()

Eliot Courtney (1):
      rust: io: use Alignment size constants

Gary Guo (1):
      rust: doc: mark `Io` as notable trait

Ian Rogers (13):
      Compiler Attributes: Add __must_init macro
      powerpc/secvar: Add missing kobject release callback to secvar_ktype
      sh: sq: Add missing kobject release callback to ktype_percpu_entry
      cpufreq: governor: Initialize kobj_type release callback statically
      dlm: Wait for kobject release before freeing dlm_ls
      xen/sys-hypervisor: Add release callback to hyp_sysfs_kobj_type
      ubifs: sysfs: Use kset_create_and_add() for ubifs_kset
      drm/amdkfd: Free queue in procfs_queue_type kobject release callback
      kobject: Require explicit initialization of struct kobj_type::release
      driver core: Require explicit initialization of class and bus_type na=
me
      driver core: auxiliary: Annotate probe and id_table with __must_init
      firmware_loader: Annotate mandatory fw_upload_ops with __must_init
      checkpatch: Recognize __must_init as a type attribute

Ivan Borovyk (1):
      samples: rust_dma: add missing newline in dev_info! call

Johan Hovold (12):
      driver core: platform: fix fwnode leak on registration failure
      driver core: fix memory leak in physical location error path
      devcoredump: fix double free on device registration failure
      software node: fix node group deregistration kernel-doc
      driver core: platform: fix swnode use-after-free on device release
      i2c: core: fix swnode use-after-free on client deregistration
      software node: fix device_add_software_node() kernel doc
      software node: ignore primary nodes in device_remove_software_node()
      driver core: platform: warn on bad fwnode assignment
      driver core: platform: tests: fix swnode reuse test description
      software node: fix software_node_notify() primary node comment
      device property: fix fwnode_get_next_child_node() comments

John Hubbard (2):
      rust: pci: add is_virtfn(), to check for VFs
      rust: pci: add domain_nr() accessor

Nicol=C3=A1s Antinori (2):
      rust: pci: remove TryFrom<&Device> implementation for &pci::Device
      rust: platform: remove TryFrom<&Device> implementation for &platform:=
:Device

Peter Colberg (5):
      rust: pci: add internal SR-IOV enable and disable helpers
      rust: pci: add vtable attribute to pci::Driver trait
      rust: pci: add num_vf(), to return number of VFs
      rust: pci: add SR-IOV enable and disable callbacks
      samples: rust: add a Rust SR-IOV PF and VF driver sample

Peter Oberparleiter (1):
      s390/cio: Allow untainted use of driver_override

Priya Bala Govindasamy (1):
      rust: scatterlist: pin `Owned::sgt` to prevent invalidating `DmaMappe=
dSgt::sgt`

Randy Dunlap (1):
      debugfs: clarify return values when disabled

Simon Song (7):
      rust: pci: add SriovEnable::enable_all(), to enable all requested VFs
      rust: pci: add reset callbacks
      rust: pci: add an error_detected callback
      rust: uaccess: support bounded forward buffer traversal
      rust: mm: add VmaRef::size() and VmaRef::pgoff()
      rust: pci: add a conversion from pci_ers_result_t to ErsResult
      rust: pci: add checks on the driver bound to a device

Ulf Hansson (3):
      driver core: fw_devlink: Print supplier's fwnode for a pending sync_s=
tate
      driver core: Fix use-after-free for devs in the deferred_sync list
      driver core: Fix race between sync_list flush and driver cleanup

Uwe Kleine-K=C3=B6nig (7):
      driver core: Disable driver overriding by default
      spi: spidev: Allow untainted use of driver_override
      remoteproc: Allow untainted use of driver_override
      uio: Allow untainted use of driver_override
      clk: imx: scu: Allow untainted use of driver_override
      slimbus: qcom-ngd-ctrl: Allow untainted use of driver_override
      ASoC: samsung: i2s: Allow untainted use of driver_override

Wenwen Fu (1):
      driver core: Don't advance the trigger count on deferred probe retrie=
s

Yashvardhan Saraf (1):
      devres: fix kernel-doc of the variadic devm_kmalloc_obj*() macros

Zhi Wang (5):
      rust: device: clarify the drvdata_borrow() safety requirement
      rust: pci: drop driver data before remove returns
      rust: pci: add typed SR-IOV PF registration data
      rust: pci: add SR-IOV enable and disable tokens
      rust: vfio: add common VFIO device handling

 Documentation/admin-guide/kernel-parameters.txt      |   9 +-
 Documentation/admin-guide/tainted-kernels.rst        |  54 +++---
 Documentation/conf.py                                |   1 +
 Documentation/filesystems/debugfs.rst                |  24 ++-
 MAINTAINERS                                          |   6 +
 arch/arm64/kernel/cpuinfo.c                          |   7 +
 arch/powerpc/kernel/secvar-sysfs.c                   |   6 +
 arch/sh/kernel/cpu/sh4/sq.c                          |   6 +
 drivers/acpi/sysfs.c                                 |   7 +
 drivers/base/attribute_container.c                   |  19 ++-
 drivers/base/auxiliary_sysfs.c                       |  17 +-
 drivers/base/base.h                                  |   2 +
 drivers/base/bus.c                                   |  61 +++++++
 drivers/base/core.c                                  |  40 ++++-
 drivers/base/dd.c                                    |  52 +++---
 drivers/base/devcoredump.c                           |   2 +
 drivers/base/platform.c                              |  49 +++---
 drivers/base/property.c                              |  10 +-
 drivers/base/swnode.c                                |  37 ++---
 drivers/base/test/platform-device-test.c             |   5 +-
 drivers/clk/imx/clk-scu.c                            |   1 +
 drivers/clk/socfpga/clk-gate-a10.c                   |   2 -
 drivers/clk/socfpga/clk.h                            |   1 -
 drivers/cpufreq/cpufreq_conservative.c               |   5 +-
 drivers/cpufreq/cpufreq_governor.c                   |   4 +-
 drivers/cpufreq/cpufreq_governor.h                   |   1 +
 drivers/cpufreq/cpufreq_ondemand.c                   |   5 +-
 drivers/dma/ioat/sysfs.c                             |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c           |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c              |  17 ++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c             |  12 +-
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c               |   5 +-
 drivers/gpu/nova-core/driver.rs                      |   1 +
 drivers/gpu/nova-core/firmware/gsp.rs                |   8 +-
 drivers/gpu/nova-core/firmware/radix3.rs             |  80 ++++-----
 drivers/gpu/nova-core/gsp/boot.rs                    |   3 +-
 drivers/i2c/i2c-core-base.c                          |  10 +-
 drivers/infiniband/hw/hfi1/sysfs.c                   |   7 +
 drivers/infiniband/hw/usnic/usnic_ib_sysfs.c         |   7 +
 drivers/parisc/pdc_stable.c                          |   8 +
 drivers/pci/pci-pf-stub.c                            |   1 +
 drivers/pci/pci-stub.c                               |   1 +
 drivers/power/supply/ab8500_fg.c                     |   8 +
 drivers/rpmsg/rpmsg_ctrl.c                           |   1 +
 drivers/rpmsg/rpmsg_ns.c                             |   5 +-
 drivers/s390/char/sclp_mem.c                         |   6 +
 drivers/s390/cio/device.c                            |   1 +
 drivers/s390/cio/vfio_ccw_drv.c                      |   1 +
 drivers/s390/crypto/vfio_ap_drv.c                    |   1 +
 drivers/slimbus/qcom-ngd-ctrl.c                      |   1 +
 drivers/soc/hisilicon/kunpeng_hccs.c                 |  18 ++
 drivers/spi/spidev.c                                 |   1 +
 drivers/uio/uio_dmem_genirq.c                        |   1 +
 drivers/uio/uio_hv_generic.c                         |   1 +
 drivers/uio/uio_pci_generic.c                        |   1 +
 drivers/uio/uio_pdrv_genirq.c                        |   1 +
 drivers/vfio/Kconfig                                 |   8 +
 drivers/vfio/cdx/main.c                              |   1 +
 drivers/vfio/fsl-mc/vfio_fsl_mc.c                    |   1 +
 drivers/vfio/pci/Kconfig                             |  10 ++
 drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c       |   3 +-
 drivers/vfio/pci/ism/main.c                          |   3 +-
 drivers/vfio/pci/mlx5/main.c                         |   3 +-
 drivers/vfio/pci/nvgrace-gpu/main.c                  |   3 +-
 drivers/vfio/pci/pds/pci_drv.c                       |   3 +-
 drivers/vfio/pci/qat/main.c                          |   3 +-
 drivers/vfio/pci/vfio_pci.c                          |   3 +-
 drivers/vfio/pci/virtio/main.c                       |   3 +-
 drivers/vfio/pci/xe/main.c                           |   3 +-
 drivers/vfio/platform/vfio_amba.c                    |   1 +
 drivers/vfio/platform/vfio_platform.c                |   1 +
 drivers/video/fbdev/omap2/omapfb/dss/display-sysfs.c |   7 +
 drivers/video/fbdev/omap2/omapfb/dss/manager-sysfs.c |   8 +
 drivers/video/fbdev/omap2/omapfb/dss/overlay-sysfs.c |   7 +
 drivers/xen/sys-hypervisor.c                         |   6 +
 fs/debugfs/file.c                                    |   6 +-
 fs/debugfs/inode.c                                   |  24 ++-
 fs/dlm/dlm_internal.h                                |   1 +
 fs/dlm/lockspace.c                                   |  26 ++-
 fs/erofs/sysfs.c                                     |  14 ++
 fs/f2fs/sysfs.c                                      |  21 +++
 fs/ocfs2/cluster/masklog.c                           |   7 +
 fs/ubifs/sysfs.c                                     |  24 +--
 include/linux/auxiliary_bus.h                        |   5 +-
 include/linux/compiler_attributes.h                  |  12 ++
 include/linux/debugfs.h                              |   5 +-
 include/linux/device.h                               |  29 ++--
 include/linux/device/bus.h                           |   2 +-
 include/linux/device/class.h                         |   2 +-
 include/linux/device/devres.h                        |   6 +-
 include/linux/device/driver.h                        |   2 +
 include/linux/firmware.h                             |   8 +-
 include/linux/kobject.h                              |   2 +-
 include/linux/panic.h                                |   3 +-
 include/linux/pci.h                                  |   7 +
 include/linux/string.h                               |  42 ++++-
 include/trace/events/module.h                        |   3 +-
 kernel/panic.c                                       |   3 +-
 lib/tests/string_kunit.c                             |  22 +++
 rust/bindings/bindings_helper.h                      |   3 +
 rust/bindings/lib.rs                                 |  78 +++++++++
 rust/helpers/helpers.c                               |   3 +-
 rust/helpers/pci.c                                   |  31 +++-
 rust/helpers/platform.c                              |   8 -
 rust/helpers/pm_runtime.c                            |  17 ++
 rust/helpers/vfio.c                                  |  12 ++
 rust/kernel/auxiliary.rs                             |  34 +---
 rust/kernel/device.rs                                |   4 +-
 rust/kernel/devres.rs                                |  11 +-
 rust/kernel/driver.rs                                |  18 +-
 rust/kernel/i2c.rs                                   |  31 +---
 rust/kernel/io.rs                                    |   6 +-
 rust/kernel/io/register.rs                           |   9 +
 rust/kernel/lib.rs                                   |   5 +
 rust/kernel/mm/virt.rs                               |  14 ++
 rust/kernel/pci.rs                                   | 388 +++++++++++++++=
+++++++++++++++++++++++-----
 rust/kernel/pci/iov.rs                               | 481 +++++++++++++++=
++++++++++++++++++++++++++++++++++++++
 rust/kernel/platform.rs                              |  55 +-----
 rust/kernel/revocable.rs                             |   5 +
 rust/kernel/scatterlist.rs                           | 143 ++++++---------=
-
 rust/kernel/serdev.rs                                |  41 +----
 rust/kernel/uaccess.rs                               |  42 ++++-
 rust/kernel/usb.rs                                   |  36 +---
 rust/kernel/vfio.rs                                  | 371 +++++++++++++++=
++++++++++++++++++++++++++
 rust/kernel/vfio/pci.rs                              | 890 +++++++++++++++=
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++=
++++++++
 samples/rust/Kconfig                                 |  11 ++
 samples/rust/Makefile                                |   1 +
 samples/rust/rust_dma.rs                             |  44 ++---
 samples/rust/rust_driver_auxiliary.rs                |   1 +
 samples/rust/rust_driver_i2c.rs                      |  18 +-
 samples/rust/rust_driver_pci.rs                      |   8 +-
 samples/rust/rust_driver_sriov/Makefile              |   2 +
 samples/rust/rust_driver_sriov/pf.rs                 | 131 +++++++++++++++
 samples/rust/rust_driver_sriov/rust_driver_sriov.rs  |  52 ++++++
 samples/rust/rust_driver_sriov/vf.rs                 |  51 ++++++
 samples/rust/rust_driver_usb.rs                      |  11 +-
 samples/rust/rust_i2c_client.rs                      |  12 +-
 scripts/checkpatch.pl                                |   2 +
 sound/soc/samsung/i2s.c                              |   1 +
 tools/debugging/kernel-chktaint                      |   9 +
 tools/lib/python/kdoc/xforms_lists.py                |   1 +
 141 files changed, 3446 insertions(+), 654 deletions(-)
 delete mode 100644 rust/helpers/platform.c
 create mode 100644 rust/helpers/pm_runtime.c
 create mode 100644 rust/helpers/vfio.c
 create mode 100644 rust/kernel/pci/iov.rs
 create mode 100644 rust/kernel/vfio.rs
 create mode 100644 rust/kernel/vfio/pci.rs
 create mode 100644 samples/rust/rust_driver_sriov/Makefile
 create mode 100644 samples/rust/rust_driver_sriov/pf.rs
 create mode 100644 samples/rust/rust_driver_sriov/rust_driver_sriov.rs
 create mode 100644 samples/rust/rust_driver_sriov/vf.rs
