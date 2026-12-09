Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831650;
	b=17Zik9+YPkszHJWQEtn6EjH0CcHa4TKMJk/iT5YQpFBPO11WLOzEWUCtKcSm9x/oO7qu
	 r9wKeyHM4XWZZmB3c2NrtsAMwQPJadd+sJ9F/QCM7UlGwxumjEMvcCH3602/VB4NFfduG
	 IUnsuTYzCEUhMANr20BRARfggOQgkhh7/knyLGdKeyL2ZGc0WhrjbfCoeXkHZWtC1FtsF
	 grWSDj3APIM0EF3tiCif2IiGo+kgInefgzaZtGFIi4Mynx2KnjQnGnKXKRfNLg4sAvAwe
	 lEfStuUiG29Y/KkFzlZP0Uq5H4iOfKDjKh6QwldTLo/+pZ1gKU95bPoensgNVki6ajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831650;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=F1OBD1/Bb6CDAzAZmsjeX0JwPgjGqWJBFrZuWpAQKbg=;
	b=G9puFztcA8BM2WT0DlwB79r1D6ruoVZ3/fIT4m3NyguF8aglZ50jbyofssBDhf12X+Yf
	 hi8oPLugc8j2Ip9oUFqaz7qSZsdPpRJNk6aUaXjsj3Q1j9lmhHz5nc4L4aS1wJIziFIvh
	 tI97S8IfeF84HkM5ltfJIynL+1N87VvlzvjfcZd1mM3sRHxLS5PjgiRRH7BuIT9l+wib2
	 6XlVKsR1IjjbX0JhDW4NEne1YpSKm7ITmbDwRcA5q3h/i7V9kLXnQnGzmQOEfwAhKEwtZ
	 V0EaLNwA40H7F/GB+KOXPbCdOPhHArMhwxC1VSyi+XkjcA6N046N/G+UayMdU7qrPIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIPYVFNG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9A5606A68B;
	Wed,  9 Dec 2026 15:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIPYVFNG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5272B1F00A12;
	Wed,  9 Dec 2026 15:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831650;
	bh=F1OBD1/Bb6CDAzAZmsjeX0JwPgjGqWJBFrZuWpAQKbg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BIPYVFNGFGHN7mMYsK3R6iMVlKJXM3IFWOtDmJnHiGe5KQPAcBxjA7F18xpMrFs1Z
	 19a6goUx8GcwyDtfuKLMP2NjQKG4gsmvtIchb79tieCjAVcPX8gCjC1XnnynC2+I1I
	 Kg654PgaNsjYbBaGTKIxjk3UtOxeSJ5QuKg9Dsmdn2VCX8mdSefQlIz0tBZkd4Y82k
	 CJiit9zBsaC1O1//SffNUhOS4Is/ia6golTb6wIxUQth7otfP+Wq89sdVJUWqLnbmM
	 QmQBPX+bUI6L3x0Otn6Ko5r7wR7pkLTStobIrm+/DrNqZWBvATjQkaSXcLRgQXVFMP
	 Izb6OyXkAitjw==
Subject: Re: [PATCH net-next v5 2/2] rust: net: phy: pass &Device to suspend,
 read_mmd and write_mmd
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
Date: Wed, 09 Dec 2026 15:54:08 +0000
Message-ID: <179683164889.3148.6648887731312234838@kernel.org>
In-Reply-To: <20261207-exp-phy-rs-maybelocked-v5-2-d4aca7b67e1f@gmail.com>
References: <20261207-exp-phy-rs-maybelocked-v5-2-d4aca7b67e1f@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch adds docs to `Driver::read_mmd` and `Driver::write_mmd`
  (rust/kernel/net/phy.rs:639, :647) saying that calling a `Device`…
- [Low] `Device::from_raw` (rust/kernel/net/phy.rs:95) lists two `#
  Safety` preconditions for `'a`: the pointer must point at a valid…

--

rust: net: phy: pass &Device to suspend, read_mmd and write_mmd

This changes the suspend, read_mmd and write_mmd callbacks of the Rust phy
Driver trait to take &Device instead of &mut Device. phylib can invoke
them without phy_device->lock held. It also documents that read_mmd and
write_mmd run with the MDIO bus lock held, and updates ax88796b_rust
accordingly.

> diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
> index 6430725f4a55a..e16c116fe1881 100644
> --- a/rust/kernel/net/phy.rs
> +++ b/rust/kernel/net/phy.rs
> @@ -375,10 +375,10 @@ impl<T: Driver> Adapter<T> {
>      /// `phydev` must be passed by the corresponding callback in `phy_driver`.
>      unsafe extern "C" fn suspend_callback(phydev: *mut bindings::phy_device) -> c_int {
>          from_result(|| {
> -            // SAFETY: The C core code ensures that the accessors on
> -            // `Device` are okay to call even though `phy_device->lock`
> -            // might not be held. `phy_device->drv` is set, see `Device`.
> -            let dev = unsafe { Device::from_raw_mut(phydev) };
> +            // SAFETY: `phydev` is valid for the duration of the callback. `phy_suspend()` does not
> +            // take `phy_device->lock`, and `phy_state_machine()` calls it right after dropping the
> +            // lock, so this gets a `&Device`.
> +            let dev = unsafe { Device::from_raw(phydev) };

[Severity: Low]
This isn't a bug, but the rewritten SAFETY comment only justifies that
phydev is valid, plus the lock state. Device::from_raw() has a second
precondition:

rust/kernel/net/phy.rs:Device::from_raw()
    /// For the duration of `'a`,
    /// - the pointer must point at a valid `phy_device`.
    /// - `(*ptr).mdio.dev` must be valid.
    unsafe fn from_raw<'a>(ptr: *mut bindings::phy_device) -> &'a Self {

Could the comment also cover the mdio.dev requirement? The returned
&Device exposes AsRef<kernel::device::Device>, and that relies on this
invariant.

The rewritten comments in read_mmd_callback() and write_mmd_callback()
leave out the same precondition.

At runtime this looks fine, because mdio.dev is embedded in phy_device and
phy_device_create() initializes it.

>              T::suspend(dev)?;
>              Ok(0)
>          })

[ ... ]

> @@ -635,12 +635,18 @@ fn resume(_dev: &mut Device) -> Result {
>      }
>  
>      /// Overrides the default MMD read function for reading a MMD register.
> -    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Result<u16> {
> +    ///
> +    /// PHYLIB calls this with the MDIO bus lock held, so calling a [`Device`] method that takes
> +    /// the MDIO bus lock here deadlocks.
> +    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u16> {

[Severity: Low]
How would a driver author know which Device methods take the MDIO bus
lock? The Device rustdoc doesn't say.

As far as I can tell, every hardware access method reachable through
&Device takes it:

  Device::read()/write() -> C22::read()/write()
    -> mdiobus_read()/mdiobus_write()

  Device::read()/write() -> C45::read()/write()
    -> phy_read_mmd()/phy_write_mmd() -> phy_lock_mdio_bus()

  Device::genphy_suspend() -> genphy_suspend() -> phy_set_bits()

The only hint is a plain comment (not a doc comment) above Device::read():

    // The MDIO bus lock serializes the access, so this takes `&self`.

Device::write() and the Register trait docs say nothing about locking. A
driver author following this rustdoc could call dev.read(C22::...) inside
read_mmd and self-deadlock on the MDIO bus mutex.

There is also no unlocked accessor, like __phy_read() or
__mdiobus_read(). So under this contract a Rust read_mmd or write_mmd
override can't touch the hardware at all.

Could the doc say which methods are affected, or state that none of the
register accessors on Device can be used here? The same applies to the new
doc text on write_mmd() below. No in-tree Rust driver implements read_mmd
or write_mmd today.

>          build_error!(VTABLE_DEFAULT_ERROR)
>      }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f%40gmail.com
