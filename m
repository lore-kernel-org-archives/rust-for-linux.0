Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831648;
	b=n8AnE1/IysNsOtXtTS1TRZ+HUd5BUJLueZwm62EYibvxxsM0dSzS2WbxrltKKgOTAEQF
	 xWSoQfC8kELDDVnke0Xi7k+K6ztxUljj30EdqJvEA4HsdZ1296VP4IVfNfgkPuIgXErsq
	 jzzZD1tiQmEz0Onca3HIKYNexKHW3nppljSgscsH5QJO/zjxzj9Pe9RM+6c1WC/jeGeMd
	 G5ssMdluNkewlsFl5TPf9sPOU+RI+B7k5E34eVTHlQm9/eUUFo2le1o5XDe6QT7JskKqC
	 eNCL5zluKI9bq8LNyDCGy9h6kK5+L2THsVVkm6wWDNv0ik7JRLdheGK/mZ1LGCJxXDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831648;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ugPzxDLAkZPM9o8zEKRdw1QhvcSLLtglBrfvjSSd+Pk=;
	b=OQDE8QWcs/V6sXfptGUaWD4jM/GtjjV1VuVUomHFA1JsuTjeyseVLr5VgzRiQfefy5gy
	 kL+lyUwrHWS5WlGAxCxIeKYR/k4D6t6PU5N4Bf7+xiE1BLhZGXx+OgHUHTJqo6zZ+9EzL
	 5EaE2sOFS3D0e56fRLJkYIzpLMUqTUPBhn3JVJS4+hGrzbKx3rDM0vh/lQLAfIz6nT7IE
	 bmo3ISAy5CAEDqe0rfw/CsIylIh9WSm/VW7kKwc1YAduIWRa1+sphIyQmRNON1Vk50BVH
	 j3c6mxaZ9qklk4sDGSRsSaeO+PlhE3c6A1iwp8c/ssXWCZwZX+lK5a7Te2zyEjIQ8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdMqCNx5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D7D606A32F;
	Wed,  9 Dec 2026 15:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdMqCNx5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E061F00936;
	Wed,  9 Dec 2026 15:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831648;
	bh=ugPzxDLAkZPM9o8zEKRdw1QhvcSLLtglBrfvjSSd+Pk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CdMqCNx5JlzTg1Xs64iKqImQDX3Kh9eWHrtrO+RnOOMkyOi0pOeXvPhdICCPL6zn/
	 L5UCED/4izI6MmT6lvDx6vPLC5gI6naF0T8byHWfeTods4trFMe/UPFnlMhO2OaSIh
	 p70DnandYQ/DjTFf8UG5sccTquDFa0BqiDOI3Et1CF6xC+8E1rVAb7w7tv3IQCGci9
	 py+P//CgaNVDfnuWhGMlckwqi4RHnANhebWZgnPOmI1yzU6fi5GgjwTBtiKuAlCv+L
	 LKUuWQDkDbToM3Wr/uuUF2dGuqbuqqmjmpUCybckW9mM+1KcpHjy+qehATddsEuy11
	 CR3xP5cXTgWog==
Subject: Re: [PATCH net-next v5 1/2] rust: net: phy: take &self in methods
 that do not need phy_device->lock
From: netdev-bot+sashiko@kernel.org
To: engineer.jjhama@gmail.com
Cc: fujita.tomonori@gmail.com, tmgross@umich.edu, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch,
 hkallweit1@gmail.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 15:54:06 +0000
Message-ID: <179683164663.3148.12229908057690348687@kernel.org>
In-Reply-To: <20261207-exp-phy-rs-maybelocked-v5-1-d4aca7b67e1f@gmail.com>
References: <20261207-exp-phy-rs-maybelocked-v5-1-d4aca7b67e1f@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] rust: net: phy: C45::read()/write() on &Device race on
  phydev->drv
- [Medium] `Device::from_raw_mut()` (rust/kernel/net/phy.rs) now has the
  safety precondition "the caller must have the exclusive access that…
- [Low] rust: net: phy: missing #[inline] on small Device and Register
  wrappers

--

rust: net: phy: take &self in methods that do not need phy_device->lock

This patch splits Device::from_raw() into a shared from_raw() and a new
from_raw_mut(). After the split, &mut Device means exclusive access to the
phy_device state that phy_device->lock protects. phy_id(), read(), write()
and genphy_suspend() now take &self, the state getters take &mut self, and
the SAFETY comments on the callbacks are updated.

> diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
> index c4e7b1d6c6f4a..6430725f4a55a 100644
> --- a/rust/kernel/net/phy.rs
> +++ b/rust/kernel/net/phy.rs
> @@ -57,50 +57,75 @@ pub enum DuplexMode {
>  /// A [`Device`] instance is created when a callback in [`Driver`] is executed. A PHY driver
>  /// executes [`Driver`]'s methods during the callback.
>  ///
> +/// A `&mut Device` has exclusive access to the state of the `phy_device` that `phy_device->lock`
> +/// protects, such as `state`, `link`, `autoneg`, `autoneg_complete`, `speed` and `duplex`, and the
> +/// methods that use that state take `&mut self`. A `&Device` makes no such claim.
> +///
> +/// PHYLIB calls the callbacks that get a `&mut Device` with `phy_device->lock` held, except:
> +///

[ ... ]

> +/// - [`Driver::soft_reset`], which `phy_init_hw()` calls without the lock while the state machine
> +///   is not running, or from a MAC driver that then ensures exclusive access. `phy_mii_ioctl()`,
> +///   which PHYLIB documents as "use at own risk", is outside this guarantee.

[ ... ]

> +    /// Creates a new mutable [`Device`] reference from a raw pointer.
> +    ///
> +    /// # Safety
> +    ///
> +    /// For the duration of `'a`,
> +    /// - the pointer must point at a valid `phy_device`.
> +    /// - `(*ptr).mdio.dev` must be valid.
> +    /// - the caller must have the exclusive access that [`Device`] describes.
> +    /// - `(*ptr).drv` must point to a valid `phy_driver`.
> +    unsafe fn from_raw_mut<'a>(ptr: *mut bindings::phy_device) -> &'a mut Self {

[Severity: Low]
This one is a nit. from_raw_mut() is new, and from_raw(), phy_id(),
read(), write(), read_paged() and genphy_suspend() are all touched
by this patch, but none of them has #[inline]. They are pointer
casts, single field reads, trait delegation or thin wrappers around
a bindings:: call. The sibling accessors is_link_up(),
is_autoneg_enabled() and is_autoneg_completed() in the same impl
block already carry #[inline], and the Rust guidelines ask for it on
small or forwarding functions in abstractions.

The same goes for the C22 and C45 implementations of Register::read()
and Register::write() in reg.rs, which forward directly to
mdiobus_read(), mdiobus_write(), phy_read_mmd() and phy_write_mmd().

Since these signatures are being changed anyway, could you add the
annotations while here, or in a small follow-up?

[ ... ]

> @@ -309,10 +334,11 @@ impl<T: Driver> Adapter<T> {
>      /// `phydev` must be passed by the corresponding callback in `phy_driver`.
>      unsafe extern "C" fn soft_reset_callback(phydev: *mut bindings::phy_device) -> c_int {
>          from_result(|| {
> -            // SAFETY: This callback is called only in contexts
> -            // where we hold `phy_device->lock`, so the accessors on
> -            // `Device` are okay to call.
> -            let dev = unsafe { Device::from_raw(phydev) };
> +            // SAFETY: `phy_init_hw()` calls this with `phy_device->lock` held, or without it while
> +            // the state machine is not running or a MAC driver ensures exclusive access. The
> +            // `phy_mii_ioctl()` path is outside this guarantee, see `Device`. `phy_device->drv` is
> +            // set, see `Device`.
> +            let dev = unsafe { Device::from_raw_mut(phydev) };

[Severity: Medium]

This SAFETY comment says the phy_mii_ioctl() path is outside the
guarantee, but soft_reset_callback() calls from_raw_mut() on every path.
On that path, isn't the new from_raw_mut() precondition left unmet? The
precondition says:

    the caller must have the exclusive access that [Device] describes

The path in question goes like this:

SIOCSMIIREG ioctl
  phy_mii_ioctl()
      if (prtad == phydev->mdio.addr &&
          devad == MII_BMCR &&
          val & BMCR_RESET)
          return phy_init_hw(phydev);
    phy_init_hw()
      phydev->drv->soft_reset(phydev)
        Adapter::soft_reset_callback()
          Device::from_raw_mut(phydev)

On this path phydev->lock is not held and the state machine is not
stopped. So phy_state_machine() can run on another CPU under
phydev->lock and write state, link, speed, duplex and autoneg at the
same time.

T::soft_reset(&mut Device) can then call state(), is_link_up(),
is_autoneg_enabled(), set_speed(), set_duplex() or the genphy_* helpers
from safe code. Is that a data race that safe Rust can reach? The in-tree
ax88796b_rust driver implements soft_reset() for all three of its PHYs.

The practical impact is limited. The path needs CAP_NET_ADMIN, the C
side of phy_mii_ioctl() is documented as "use at own risk", and it writes
autoneg, duplex and speed without the lock itself. Still, the commit
message gives the goal as:

    so that safe code cannot use that state without the access

The later patch "rust: net: phy: pass &Device to suspend, read_mmd and
write_mmd" does not change soft_reset_callback(), so this is still open
at the end of the series.

Could soft_reset get a &Device instead? Or could the ioctl path get a
real exclusivity argument, rather than being carved out in a comment?

>              T::soft_reset(dev)?;
>              Ok(0)
>          })

[ ... ]

> @@ -178,21 +203,21 @@ pub fn set_duplex(&mut self, mode: DuplexMode) {
>      }
>  
>      /// Reads a PHY register.
> -    // This function reads a hardware register and updates the stats so takes `&mut self`.
> -    pub fn read<R: reg::Register>(&mut self, reg: R) -> Result<u16> {
> +    // The MDIO bus lock serializes the access, so this takes `&self`.
> +    pub fn read<R: reg::Register>(&self, reg: R) -> Result<u16> {
>          reg.read(self)
>      }
>  
>      /// Writes a PHY register.
> -    pub fn write<R: reg::Register>(&mut self, reg: R, val: u16) -> Result {
> +    pub fn write<R: reg::Register>(&self, reg: R, val: u16) -> Result {
>          reg.write(self, val)
>      }
>  
>      /// Reads a paged register.
>      pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
>          let phydev = self.0.get();
> -        // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
> -        // So it's just an FFI call.
> +        // SAFETY: `phydev` is pointing to a valid object, and `phydev->drv` to a valid
> +        // `phy_driver`, by the type invariant of `Self`.
>          let ret = unsafe { bindings::phy_read_paged(phydev, page.into(), regnum.into()) };
>  
>          to_result(ret).map(|()| ret as u16)

[Severity: High]
Is the MDIO bus lock really enough here for C45 registers?

C22::read() and C22::write() go straight to mdiobus_read() and
mdiobus_write() using mdio.bus and mdio.addr, but C45::read() and
C45::write() call phy_read_mmd() and phy_write_mmd(). Those take
bus->mdio_lock and then __phy_read_mmd() and __phy_write_mmd() do:

    if (phydev->drv && phydev->drv->read_mmd)
        return phydev->drv->read_mmd(phydev, devad, regnum);

so they read phydev->drv and call through it. This patch puts the
invariant that self.0.drv points to a valid phy_driver only on
&mut Device, and read_paged() stays on &mut self for that reason.
Yet Device::read() and Device::write() with a C45 register are now
reachable from a &Device.

Driver::match_phy_device() gets exactly such a &Device, and the new
SAFETY comment in match_phy_device_callback() says phy_bus_match()
calls it without any PHY lock, possibly on a device that is bound to
another driver:

__driver_attach() / bind_store()
  driver_match_device()
    phy_bus_match()
      Adapter::match_phy_device_callback()
        T::match_phy_device(dev)
          dev.read(C45::new(...))
            phy_read_mmd()
              __phy_read_mmd()
                phydev->drv->read_mmd()

driver_match_device() runs before device_lock(dev) is taken. At the
same time phy_remove() can run phydev->drv->remove() and then set
phydev->drv = NULL under device_lock but without mdio_lock, after
which the other driver's module can be unloaded. Doesn't that let
safe Rust race on phydev->drv, or call through a phy_driver whose
module text is gone?

There also seems to be a variant without any concurrency. phy_probe()
sets phydev->drv before calling the driver's probe and does not clear
it on its error paths. If that driver is then unloaded, a later
match_phy_device() from another Rust driver doing a C45 read would
follow a stale phydev->drv.

Reaching this needs bind/unbind via sysfs or module load/unload, so
it is privileged, but it is still a soundness hole in a safe API.
The second patch in the series changes read_mmd_callback() and
write_mmd_callback(), but leaves C45::read(), C45::write() and
match_phy_device_callback() as they are, so this is still open at
the end of the series.

Could C45 access stay on &mut self, for example by keeping only the
C22 path available from a &Device? Or is there something that keeps
phydev->drv stable during match_phy_device() that I am missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f%40gmail.com
