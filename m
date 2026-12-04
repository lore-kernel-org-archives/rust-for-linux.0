Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384517;
	b=F9sujgEROyf9MuLc3FsP3oTjkdTPXBvEoTceadInFwgTm+pcWUC085gyVe1qYTTo9FCQ
	 wY6eolEtaL79w97vp0MHwytUxsli3jEQb3XS7WGM8Mk9DO6jxHBIU1yQJsf+f4BeV7PtH
	 gONigztiRK1vtOGrBQUXITlPQH60A0SMicGCZXYIFhQF0rQa+c9NRfETLNg+Zj4AGlbGg
	 dtNv0IqCFpmv+ilqfm9rwli+737BmQ/0zBuKXcs4zu6mmzlhUzBR5NBivs8yBN+JxYZyY
	 525GhmrHtpn3/I6wWhzSb0KnAKwvInM7XVsonq+2l2YNSpHgc0pkK4766TwTmp7icHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384517;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4KL74VQZIxdN0Cb5H8PBY20zyUb9SYC0i3PPEg0WSZM=;
	b=pe+xmx8loPPWn+CEGDkOVCN+qR79kYP3DR4Z4Lsi0PEUbKtE7jbrKW7cT6HglDR8slB1
	 /Uz42Zx5EAa0aF73A4ub+g+rH+04dfzWtfEpXHIRm1S+ZwdhZ2C7zOTX4R+tDEf+RhMa1
	 Va5Vis1g0EmRyGcsRrRiveP70Y5TOpDyQwRJcmbtxwIgo+odpsDMU9KtsJoPXBugRyffd
	 DLFduYh+r/ddz9cZQAo58yO1SzD8ef3CjSj6Ur4KtI98A5hsIB8Pbdv2XfyI+FQ4HqQ0D
	 Puo8ulEVFFRGFRYipiuhtIJPOLjjAAYa/BAjqqJaWbNhoQjmEgfH3nogwuhjiVTyrtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=CR7Kllfl;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=+jXWcera;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3E4606A330
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 11:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3E4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=CR7Kllfl;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=+jXWcera
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796384513; x=1796989313;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=4KL74VQZIxdN0Cb5H8PBY20zyUb9SYC0i3PPEg0WSZM=;
	b=CR7KllflhqvX/+qYVGtrol/cx6Ka2xUlXeMH2O8/QB2ZfPnbbhQB+5lyvh7aOixPC2gi2ZJJ0bYm4
	 nIJX9GaX/BgkHieoDCvNeU4SEPnh6mYGka81j0k+gS9WNcvZpSodz/g5HiCE9Uh0BCDY18h0AxgKTv
	 uUcxmydUQhzT3fLaOwCOGYAMF9D/IVH4nfTPZRu1DyUSogI6/g9ehbOzXM5jTGsPyJpF8YjLvgA7FT
	 nmdDBFaBulYnRPoMyOvOCCMuozd1r6AMqlVnY87n9nYgvUfiVPTwGxwWkgx+ok6beKobNO28tcMO3D
	 R86x3Dw76ZRgZx4Sq2FidJs0CN9RbFQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796384513; x=1796989313;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=4KL74VQZIxdN0Cb5H8PBY20zyUb9SYC0i3PPEg0WSZM=;
	b=+jXWceraZAEicPoY8xHrJd54JdDSxgP7fxkBC0WdjJRsiAsEnRLEHibZ4UDoTzEk/2dYYRIGk4C6r
	 BjtQKUxDg==
X-HalOne-ID: af3776b6-efd7-11f1-9281-816d8bbe17ea
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay6.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id af3776b6-efd7-11f1-9281-816d8bbe17ea;
	Fri, 04 Dec 2026 11:41:52 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Jens Axboe <axboe@kernel.dk>,
	Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v3 0/3] rust: block: add rbrd, a RAM backed block driver
Date: Fri,  4 Dec 2026 12:41:44 +0100
Message-ID: <20261204114147.243508-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds rbrd, a RAM backed block driver written in Rust that
works like brd, together with the Rust abstractions it needs:

1) a `Guarded` page kind: a reference counted page whose data is only
   accessed under a bit spinlock in `page->private`. A guard gives
   access to the page data as a byte slice while the lock is held, and
   `try_get_raw()` takes a speculative reference for lock-free lookups;
2) a `discard_granularity` option for `GenDiskBuilder`;
3) the driver itself, configured through configfs like rnull. Its pages
   are kept in a flat array of atomic page pointers, so finding, adding
   or removing a page takes no lock.

Unlike brd, rbrd never lets a read and a write copy the same page at
the same time: each copy holds the page's bit spinlock. brd allows
this race, so a read that overlaps a write can return a torn mix of
old and new data. In Rust the race would also be undefined behaviour.

This guarantee costs very little now. Under parallel load rbrd matches
brd: with 16 or more threads, writes run at 98-100% of brd's rate, and
64k I/O runs at 99-103% (O_DIRECT, 1 GiB device, 24 vCPU KVM guest on
a Xeon host pinned to one NUMA node, both drivers on the same kernel,
median of 3 boots, kIOPS):

  test                   brd    rbrd   rbrd/brd
  write 4k, 16 threads  5572    5468     98%
  write 4k, 48 threads  5444    5333     98%
  randwrite 4k, 24 thr  5797    5789    100%
  randwrite 4k, 48 thr  5727    5735    100%
  read 64k, 24 threads   264     270    102%
  read 64k, 48 threads   262     266    102%
  write 64k, 24 threads  258     259    101%
  randwrite 64k, 24 thr  263     270    103%

rbrd was stress tested with data verification on 4k and 512-byte
block devices while a third device was created, used and removed in a
loop, on a normal kernel and on a KASAN, lockdep and kmemleak build:
no errors, no leaks and a clean dmesg. The Rust doctests, including
the new `alloc_guarded()` example, pass.

Changes since v2:
- The module is built from rbrd.o, so that its name is rbrd, as in
  module!. v2 built rbrd_mod.o: when built in, modules.builtin listed
  rbrd_mod.ko while the modinfo strings were prefixed with "rbrd.", so
  modinfo could not show the module's information under either name. The
  Makefile also gets its SPDX line.
- New patch 2 adds GenDiskBuilder::discard_granularity(), and rbrd sets
  the granularity to PAGE_SIZE, like brd. It defaulted to the physical
  block size, so a device with 512-byte blocks advertised a 512-byte
  granularity although rbrd only frees whole pages, and the block layer
  split discards larger than the maximum discard size at 512-byte
  boundaries, leaving the page across the split allocated.
- lookup_page() retries, like brd_lookup_page(), when try_get_raw()
  finds the page's reference count at zero. A discard has emptied the
  slot by then, but a writer may have refilled it, and returning None
  reported that slot as empty: reads returned zeroes, and writes made a
  needless GFP_NOWAIT allocation, which could fail the write.
- The size is a usize rather than a u64: core formats a u64 by dividing
  it, which 32-bit kernels do not provide (on 32-bit ARM,
  __aeabi_uldivmod is a stub that BUG()s), so reading back a size of
  1000 MiB or more oopsed, with the device's configuration mutex held.
  The number of pages of a device has to fit in a usize anyway.

Changes since v1:
- Rebased onto rnull-v7.4-rc2, which provides bio segment iteration
  and request accessors, so the v1 patch adding them is dropped.
- The per-page locking of v1 is replaced by a new `Guarded` page kind:
  a reference counted page whose data is only accessed under a bit
  spinlock in `page->private`. A `Page<Guarded>` only dereferences to
  `Page<Base>`, so safe code cannot reach its data in other ways, such
  as `with_page_as_sysmem_local()` or mapping it with
  `vm_insert_page()`, and `lock_data()` is safe. The lock guard
  exposes the page data as `&[u8]` / `&mut [u8]`.
- rbrd copies with the `Segment` read/write API, reads unwritten
  sectors from a zeroed page and allocates zeroed pages with
  `Page::alloc_guarded()`.

The series is based on rnull-v7.4-rc2 from
https://github.com/metaspace/linux. The patches were written with the
Claude Code AI coding assistant, which also did the testing.

Igor Belousov (2):
  rust: page: add guarded pages
  block: rust: add `discard_granularity` option to `GenDiskBuilder`

Vitaly Wool (2):
  rust: block: add rbrd, a RAM backed block driver

 MAINTAINERS                      |   1 +
 drivers/block/Kconfig            |   1 +
 drivers/block/Makefile           |   1 +
 drivers/block/rbrd/Kconfig       |  17 ++
 drivers/block/rbrd/Makefile      |   3 +
 drivers/block/rbrd/configfs.rs   | 195 +++++++++++++
 drivers/block/rbrd/rbrd.rs       | 483 +++++++++++++++++++++++++++++++
 rust/helpers/bit_spinlock.c      |  13 +
 rust/helpers/helpers.c           |   1 +
 rust/helpers/page.c              |   5 +
 rust/kernel/block/mq/gen_disk.rs |  13 +
 rust/kernel/page.rs              | 235 +++++++++++++++
 12 files changed, 968 insertions(+)
 create mode 100644 drivers/block/rbrd/Kconfig
 create mode 100644 drivers/block/rbrd/Makefile
 create mode 100644 drivers/block/rbrd/configfs.rs
 create mode 100644 drivers/block/rbrd/rbrd.rs
 create mode 100644 rust/helpers/bit_spinlock.c


base-commit: 9c0fceca4feed5f1056f55abe9c7c70731402776
-- 
2.39.5

