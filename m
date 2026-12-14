Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233778;
	b=sckyi1WBM2A5BKgr5pgr72QOLDebn0nw64h5Ag51Jyins27XS1xW2ExZGrBn4JByn3tG
	 +bQiLtSvB8y1vJQR1a3d7aSvDmmRd3Q3rJAPt9yvoYirRWqvoJJDBVSomSpMuye58Ij3W
	 bh5Huf7jR7fe4rye+F+elDWg2t3yM5FzNpYiNESk0Op6VcP8Hm0nedzTl4uZ4t6Z6r0Tr
	 IKA6LY6UXS93HProlNVw6cuMlzy7GjMwnSLqUlnU4JasZQFv9pu7HOLcZTI7YXTUqCA2p
	 Mblc/PqkoqVoiAQQ8ZyYfi65AE9lVkGJitAmSrjLlI1qk3m9HEMGdBui62S1TR6GONA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233778;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pX54Ax/5QMHjbgRfYX/riFbGOlVXt9Mq1wrk5/1VJ4k=;
	b=2xI82pQ2LNLPBsi3xL7e3i0S/rqHNc+zbHnu0yO9wLOo/7sgq7nUwqMvra7KQoWq3ubH
	 mcKVP+6mFFb6NtCPz4Q06h0sTeHsITEvzYgBMs/lZx0yq6CsxKmWsVEQTusFcSYw6WToG
	 9SqxOQ5brkIGWdj0BtA5+XtIRH+nHkiJg8Q5sh+0Evl/2zV+irxfr1EUNkenaTNlfa66t
	 /SqNoASwaB4EX5bzXa/Gu9M0oonqa8RHFTHFhF/jrnEXpREsBe/LLmFbbtb+7tqpoa2qu
	 s8oIO2gTGIOvDy4FZzkTELrORb5Dfo/tGUBMQ72gZcalPXfRSB85Ve+dmNYB6z+wrdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTv5dKp3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12B3606A31D;
	Mon, 14 Dec 2026 07:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTv5dKp3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7971F00936;
	Mon, 14 Dec 2026 07:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233778;
	bh=pX54Ax/5QMHjbgRfYX/riFbGOlVXt9Mq1wrk5/1VJ4k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WTv5dKp3enLjDVuslj4g4EM6Qtspxn974UCgUKthDGVHSoNbvVJvRLgw5uyQYjH9U
	 FDHbcrl4dMKQ3Lx2o9kpMwQFwaFH0MtuzyN/Cb8rd5Gyo6nT62noSEn9tYG/0ef5Q1
	 uGVODZ/+liVZk9Ii+r15L4FnloUHaKdAvEZY4GeBnCa2D/fVyrX3liNYSvFZ8MX01U
	 wWT1DmNZBByBtaBakWYjKWHC4VHqF1sXqiffOdlBH4/GSVx8JAdrOs0oN4EYn8xjaM
	 zyec4k7zt7pGMRTROdbRZZ07TqzCV+33AIeD2c+0kWGduU6TcxYXw6x1yO3uPkepsf
	 ECnb/DtlF+nYw==
Subject: Re: [PATCH net-next v6 1/2] rust: net: phy: make &mut Device mean
 exclusive access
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
Date: Mon, 14 Dec 2026 07:36:16 +0000
Message-ID: <179723377676.3136.5016019510360969982@kernel.org>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
References: <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] `Adapter::soft_reset_callback` (rust/kernel/net/phy.rs:335-345)
  still creates a `&mut Device` with `Device::from_raw_mut()` on paths…
- [Low] rust: net: phy: missing inline attribute on small Device methods

--

rust: net: phy: make &mut Device mean exclusive access

This patch splits Device::from_raw() into a shared from_raw() and a new
from_raw_mut(). With it, a &mut Device means exclusive access to the
phy_device state that phy_device->lock protects. The accessors that read
that state now take &mut self, genphy_suspend() takes &self, and the
callback SAFETY comments are rewritten to say when PHYLIB calls them
without the lock.

> diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
> index c4e7b1d6c6f4a..f0b1e3e91b147 100644
> --- a/rust/kernel/net/phy.rs
> +++ b/rust/kernel/net/phy.rs
> @@ -57,50 +57,75 @@ pub enum DuplexMode {

[ ... ]

> +/// - [`Driver::soft_reset`], which `phy_init_hw()` calls without the lock while the state machine
> +///   is not running, or from a MAC driver that then ensures exclusive access. `phy_mii_ioctl()`,
> +///   which PHYLIB documents as "use at own risk", is outside this guarantee.

[ ... ]

>  /// # Invariants
>  ///
> -/// - Referencing a `phy_device` using this struct asserts that you are in
> -///   a context where all methods defined on this struct are safe to call.
> -/// - This struct always has a valid `self.0.mdio.dev`.
> +/// - `self.0` is a valid `phy_device`, and `self.0.mdio.dev` is a valid `struct device`.
> +/// - For the lifetime of a `&mut Device`, no other thread accesses the state of the `phy_device`
> +///   that `phy_device->lock` protects, and `self.0.drv` points to a valid `phy_driver`.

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
>              T::soft_reset(dev)?;
>              Ok(0)
>          })

[Severity: High]
Does soft_reset_callback() still give out a &mut Device on paths that
lack the exclusive access from_raw_mut() requires?

The SAFETY comment says the phy_mii_ioctl() path is outside the
guarantee. Even so, from_raw_mut() is called unconditionally, and its
precondition says "the caller must have the exclusive access that
[Device] describes".

phy_mii_ioctl() runs under RTNL only, and RTNL does not exclude
phydev->lock. On SIOCSMIIREG with BMCR_RESET it reaches soft_reset:

drivers/net/phy/phy.c:phy_mii_ioctl() {
    ...
		if (prtad == phydev->mdio.addr &&
		    devad == MII_BMCR &&
		    val & BMCR_RESET)
			return phy_init_hw(phydev);
    ...
}

phy_init_hw() calls phydev->drv->soft_reset() without taking or
asserting phydev->lock. Meanwhile phy_state_machine() can write state,
link, speed and duplex under phydev->lock.

An in-tree Rust driver can reach this path. The AX88772A/C netdev ops in
asix_devices.c use .ndo_eth_ioctl = phy_do_ioctl_running, and
ax88796b_rust implements soft_reset:

  phy_do_ioctl_running()
    phy_mii_ioctl()
      phy_init_hw()
        Adapter::soft_reset_callback()
          Device::from_raw_mut()

Safe code in Driver::soft_reset could then call dev.state(),
dev.is_link_up(), dev.set_speed() or dev.set_duplex(), and those would
race with the locked writers. asix_soft_reset() doesn't do this today,
but the API allows it.

The other part of the justification is that an unlocked phy_init_hw()
call comes from "a MAC driver that then ensures exclusive access". Does
that hold for in-tree callers? bcmgenet_irq_task() runs from a work item
while the PHY state machine is active:

drivers/net/ethernet/broadcom/genet/bcmgenet.c:bcmgenet_irq_task() {
    ...
	if (status & UMAC_IRQ_PHY_DET_R &&
	    priv->dev->phydev->autoneg != AUTONEG_ENABLE) {
		phy_init_hw(priv->dev->phydev);
		genphy_config_aneg(priv->dev->phydev);
	}
    ...
}

tc35815_restart() does the same from tc35815_restart_work.

The commit message says the goal is "so that safe code cannot use that
state without the access". To make that hold for soft_reset, should it
receive something other than a &mut Device, or get its exclusion some
other way?

The follow-up patch in the series ("rust: net: phy: pass &Device to
suspend, read_mmd and write_mmd") doesn't change soft_reset, so this
problem is still there at the end of the series.

[ ... ]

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
> +/// - [`Driver::probe`] and [`Driver::get_features`], which `phy_probe()` calls without the lock
> +///   before the device is attached.
> +/// - [`Driver::soft_reset`], which `phy_init_hw()` calls without the lock while the state machine
> +///   is not running, or from a MAC driver that then ensures exclusive access. `phy_mii_ioctl()`,
> +///   which PHYLIB documents as "use at own risk", is outside this guarantee.
> +/// - [`Driver::read_status`], when a MAC driver calls `phy_read_status()` directly. The MAC
> +///   driver is then responsible for exclusive access.
> +///
> +/// `phy_probe()` sets `phy_device->drv` before it calls any of these callbacks, and it stays valid
> +/// while the driver is bound.
> +///
>  /// # Invariants
>  ///
> -/// - Referencing a `phy_device` using this struct asserts that you are in
> -///   a context where all methods defined on this struct are safe to call.
> -/// - This struct always has a valid `self.0.mdio.dev`.
> +/// - `self.0` is a valid `phy_device`, and `self.0.mdio.dev` is a valid `struct device`.
> +/// - For the lifetime of a `&mut Device`, no other thread accesses the state of the `phy_device`
> +///   that `phy_device->lock` protects, and `self.0.drv` points to a valid `phy_driver`.
>  ///
>  /// [`struct phy_device`]: srctree/include/linux/phy.h
> -// During the calls to most functions in [`Driver`], the C side (`PHYLIB`) holds a lock that is
> -// unique for every instance of [`Device`]. `PHYLIB` uses a different serialization technique for
> -// [`Driver::resume`] and [`Driver::suspend`]: `PHYLIB` updates `phy_device`'s state with
> -// the lock held, thus guaranteeing that [`Driver::resume`] has exclusive access to the instance.
> -// [`Driver::resume`] and [`Driver::suspend`] also are called where only one thread can access
> -// to the instance.
>  #[repr(transparent)]
>  pub struct Device(Opaque<bindings::phy_device>);
>  
>  impl Device {
> -    /// Creates a new [`Device`] instance from a raw pointer.
> +    /// Creates a new shared [`Device`] reference from a raw pointer.
>      ///
>      /// # Safety
>      ///
>      /// For the duration of `'a`,
> -    /// - the pointer must point at a valid `phy_device`, and the caller
> -    ///   must be in a context where all methods defined on this struct
> -    ///   are safe to call.
> -    /// - `(*ptr).mdio.dev` must be a valid.
> -    unsafe fn from_raw<'a>(ptr: *mut bindings::phy_device) -> &'a mut Self {
> +    /// - the pointer must point at a valid `phy_device`.
> +    /// - `(*ptr).mdio.dev` must be valid.
> +    unsafe fn from_raw<'a>(ptr: *mut bindings::phy_device) -> &'a Self {
>          // CAST: `Self` is a `repr(transparent)` wrapper around `bindings::phy_device`.
>          let ptr = ptr.cast::<Self>();
> -        // SAFETY: by the function requirements the pointer is valid and we have unique access for
> -        // the duration of `'a`.
> +        // SAFETY: By the function requirements the pointer is valid for `'a`.
> +        unsafe { &*ptr }
> +    }
> +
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
> +        // CAST: `Self` is a `repr(transparent)` wrapper around `bindings::phy_device`.
> +        let ptr = ptr.cast::<Self>();
> +        // SAFETY: By the function requirements the pointer is valid for `'a`. `Opaque` permits
> +        // other references to the same `phy_device`, e.g. in a concurrent `&Device` callback.
>          unsafe { &mut *ptr }
>      }
>  
>      /// Gets the id of the PHY.
>      pub fn phy_id(&self) -> u32 {
>          let phydev = self.0.get();
> -        // SAFETY: The struct invariant ensures that we may access
> -        // this field without additional synchronization.
> +        // SAFETY: `phydev` is valid by the type invariant of `Self`. `phy_id` is set by
> +        // `phy_device_create()` and never written afterwards.
>          unsafe { (*phydev).phy_id }
>      }
>  
>      /// Gets the state of PHY state machine states.
> -    pub fn state(&self) -> DeviceState {
> +    pub fn state(&mut self) -> DeviceState {
>          let phydev = self.0.get();
>          // SAFETY: The struct invariant ensures that we may access
>          // this field without additional synchronization.

[Severity: Low]
This is a nit, but the patch already touches these functions, so
should the small helpers here carry #[inline]? The Rust guidelines ask
for #[inline] on small functions and on thin wrappers around a binding
call in abstractions like kernel::net::phy.

from_raw_mut() is new and is only a pointer cast plus a reborrow.
from_raw() has the same shape after this change. phy_id() is a single
field read. read_paged() and genphy_suspend() only forward to
bindings::phy_read_paged() and bindings::genphy_suspend(). None of
them are marked, while the neighbouring is_link_up(),
is_autoneg_enabled() and is_autoneg_completed() are.

There is no functional impact. It only affects code generation and
consistency with the guidelines. Would you add the attributes in this
patch? Or would you leave phy_id(), read_paged() and genphy_suspend()
for a separate cleanup, since they predate the patch, and only mark
the new from_raw_mut() here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7%40gmail.com
