Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233781;
	b=gmMB/kw6RJ5SwHjAMJeGSDheuOOhl65YYBawu20brNcBT14yfaoIk7xzUaBSp6uVjLBL
	 4t9aZxaLdk18bujzgODVSx4ObvtG3N/x1og5bjmBIWgFUmeyGFFcLEYElnebLljEUWujr
	 0El+Akcbycsoo1wQ6VRtb3O/UCPsqu9jnoue4gkGQp8iXgdh5+//l6Mxl82ypuu2liZ6y
	 L+bPMA7j/xsemHHY3fUk2MMF+ApAVNcniLbNcL76BoJs/qyXGMfZGAUVEHROJF0FAg/p6
	 /jAShEUZpnE9kOYa2oInQFSkBSC6pKfELim7nirqT3xnFJrMeDn2Xf6Jc8+4VO+1x3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233781;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PBqwNHEslOXfKfDxhXfrjwIk6cvIoCD3eb0a8cg58D8=;
	b=b5aeoXYqj5/LO4v/HZtmZASv0p+IjxSnwp1sNS16CW60nQLQJgCwTAcunefT8SLDzoaE
	 FYlXV8D/L2R+jVw7IYL42pYtyJMqGHYnNKkc/S4EGXKOePcXjIjBYV4o51DCKwhXNEFEh
	 5rpwIfTcegpTJMXfEzAQSMnHG3+cnWcTUkz6gyo4UyYEMR4Z18bolt8pBTdXPj8MReUai
	 SUS+1kTz+0Z/5N+q8GYsipZDF+pcwFvLecpKorkqNp4ptUJD833AfaD31YdGiNrgi/kUh
	 iQIejJXahiYOo/7HQoCm1pZHQAR6mSyXmaT5az6F2rz6AwVohDFFFZ0OT/E+9NKkUrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6ZXIQVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F84606A32F;
	Mon, 14 Dec 2026 07:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6ZXIQVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35FBB1F01564;
	Mon, 14 Dec 2026 07:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233780;
	bh=PBqwNHEslOXfKfDxhXfrjwIk6cvIoCD3eb0a8cg58D8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A6ZXIQVbs51TPR/KT/IfTS8bM9lOQ5gOTeu1vs24U1tjMJdT51lzwvP8uWPFQZP8c
	 TZ4tYC3r0zTpnEdOc1r0WsMHtqNEuEl6d9wqz/wC/jyGHtKIHJ7PYVJoASLOCKqgFU
	 YTZqvK6CBWociOdvtXagXz0hTwvoUvLItrhyvdEeXOqiKvW1fpDTAi8kq31LtvcucZ
	 Ag60yFOxHEBoy/18BQQe2Q3NBGAx8xeDo99zWseZHeDLz03vzOU+RcWAB6jqWyBGTJ
	 UkVMrcIZaxE84Cx8qSGgdLvkHt94UuSB3C3hwpi7gN1eiuM3KqR+S8vq9LAzdIjWpm
	 vqCyvx+F3Yxag==
Subject: Re: [PATCH net-next v6 2/2] rust: net: phy: pass &Device to suspend,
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
Date: Mon, 14 Dec 2026 07:36:18 +0000
Message-ID: <179723377873.3136.8017274775250535130@kernel.org>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-2-9906ef758ec7@gmail.com>
References: <20261210-exp-phy-rs-maybelocked-v6-2-9906ef758ec7@gmail.com>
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

- [Low] After this patch, `Driver::suspend` receives a `&Device`
  (rust/kernel/net/phy.rs, line 629).
- [Low] The comment on `Device::read` (rust/kernel/net/phy.rs, line 206)
  says: "This function reads a hardware register and updates the stats…

--

rust: net: phy: pass &Device to suspend, read_mmd and write_mmd

This commit changes the Rust PHY abstraction so that the suspend, read_mmd
and write_mmd callbacks get a &Device instead of a &mut Device, because
PHYLIB can call them without holding phy_device->lock. It also documents
that genphy_suspend() deadlocks inside read_mmd and write_mmd, and updates
ax88796b_rust to match.

> diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
> index f0b1e3e91b147..445321a0471dd 100644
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
> +            // SAFETY: `phydev` and its `mdio.dev` are valid for the duration of the callback.
> +            // `phy_suspend()` does not take `phy_device->lock`, and `phy_state_machine()` calls it
> +            // right after dropping the lock, so this gets a `&Device`.
> +            let dev = unsafe { Device::from_raw(phydev) };
>              T::suspend(dev)?;
>              Ok(0)
>          })

[Severity: Low]

This isn't a bug, but the comment on Device::read() in rust/kernel/net/phy.rs
now contradicts what this callback relies on:

    /// Reads a PHY register.
    // This function reads a hardware register and updates the stats so takes `&mut self`.
    pub fn read<R: reg::Register>(&mut self, reg: R) -> Result<u16> {

Device::genphy_suspend() takes &self. The previous patch in this series,
"rust: net: phy: make &mut Device mean exclusive access", made that change.
It still does the same kind of work as read():

genphy_suspend()->phy_set_bits() does a read-modify-write of BMCR through
__mdiobus_read() and __mdiobus_write(). Both of those call
mdiobus_stats_acct(&bus->stats[addr], ...).

Those stats belong to the mii_bus and are shared by every PHY on the bus.
The bus lock and the u64_stats syncp serialize them, so &mut Device never
protected them.

Should the comment on Device::read() give the real reason for &mut self? Or
should read() take &self, like genphy_suspend() does now?

[ ... ]

> @@ -626,7 +626,7 @@ fn read_status(_dev: &mut Device) -> Result<u16> {
>      }
>  
>      /// Suspends the hardware, saving state if needed.
> -    fn suspend(_dev: &mut Device) -> Result {
> +    fn suspend(_dev: &Device) -> Result {
>          build_error!(VTABLE_DEFAULT_ERROR)
>      }

[Severity: Low]

With suspend now receiving &Device, can a Rust PHY driver still read or
write any register from its suspend callback?

Device::read(), Device::write() and Device::read_paged() all still take
&mut self. That leaves genphy_suspend() as the only register-touching method
reachable through &Device. The doc comment above still says "Suspends the
hardware, saving state if needed".

A common C pattern is dp83822_suspend() in drivers/net/phy/dp83822.c:

    value = phy_read_mmd(phydev, MDIO_MMD_VEND2, MII_DP83822_WOL_CFG);

    if (!(value & DP83822_WOL_EN))
        genphy_suspend(phydev);

Before this patch, a Rust driver could write this with dev.read(C45::new(...)).
After it, that call no longer compiles inside suspend.

The commit message says ax88796b_rust, the only user, calls only
genphy_suspend(). It doesn't say that suspend implementations are now
limited to that one call.

The previous patch argued that genphy_suspend() can take &self because the
MDIO bus lock serializes its register access. The plain C22 accessors
(mdiobus_read() and mdiobus_write()) are serialized the same way and don't
touch state protected by phy_device->lock. Could they take &self too? If
not, should the suspend doc comment be updated?

The read_mmd and write_mmd part of this doesn't apply. PHYLIB already holds
the MDIO bus lock when it calls those callbacks, so they could never do Rust
register I/O without deadlocking.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7%40gmail.com
