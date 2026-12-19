Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639611;
	b=r7TDA1qIjCWOHnM90xYdYVJLrX3RJNRRis8wQerJoiwWDw+B+dWgZ3T4vuui63DcpUG8
	 G9gW2Z5HpMsrEaO7WcmY9Xjpkz5ARxWFlQhIIQvFDEG0fqKez2YERcjVAM8Np2yZho9IJ
	 1GCRCisXCAMGM0jaIbjM6HGhRxrJofBBTemQ7jynh9UuGcco1R7tzMzBsr7mlz4XGn/Vc
	 sHgWD+hjR/ZecHFhLj0ru1bN7l4XT/V4nyYYd+/42PckgdexTbQyoV8v6ADfaCJjraMkV
	 XLb7RZCYyGMc04zBuMGKnWyUsRisasKH2hiDrnb3NTZJrryhhofEYwn5byVl3SFZhgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=N0hhtZ+N/19Xd8mQaa8Scl26oh03QYzSjOg8dqkwyOQ=;
	b=0eBr1PR8li8SSYisXwMgHBjlCJKkcpSSOF3iLR0PPuTuyN50wx0d0ObC+jTKpZPB7PBZ
	 iZucXIWIKweCD+uG2fLiL3JPwq8oNI6msi5u+R0UvixeGbqJg7dz9pCDWgbdJfh6JvSIM
	 Elu2Suu9xmFKIlU8QWvBTAQ4ncCBGVIzhuvnjFI1t8x5UefNtCyDt39A4DbJAtOBaVU29
	 VxguPlrouydrxTbV69D9UtAiDpDEl/6SBA1uURlWD30t/K76Ee04pC0U8OQslVokAxjBc
	 m5YNzPcCwvfB2BUd8e8huKozk+bVn/PwC1FDHkya/sRsK6Klo7XWtCiD5T3Ok/JNsRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3JcAaFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCE8606A339;
	Sat, 19 Dec 2026 00:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3JcAaFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27D61F000D9;
	Sat, 19 Dec 2026 00:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797639611;
	bh=N0hhtZ+N/19Xd8mQaa8Scl26oh03QYzSjOg8dqkwyOQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=T3JcAaFxSZ+6fTm0m4DU5ytwQj4hCjsUPJpJ81TiWtQGpPPvpGf4WA2ACqk9eDH3q
	 TTqgjEaK6/LTcVWEI7S5W7auSWPk5fOaIx2ho5EMEzty4FOHIvl7w8/NBQMsuB+YK9
	 Sx95lQ43MXY7h4jgmVUwHYteLcH1muYqJ8/VYjzb/zOVYRzd2mgimdJUfh6HbMD8kl
	 eWeyivGNAypENI4TBX3y/NCICJC2fTTtAn4sDAjcDE636utyFFiQo1jg/L3xiwJTer
	 8L+D2Cu9lYdWlM/u9GBQ4egt4hFwUJJZLEmzHqPFfrpDbTjroFj+GSDMSPigvl/YoS
	 mOnxJsItfW5JQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D0939301A8;
	Sat, 19 Dec 2026 00:20:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next v6 0/2] rust: net: phy: pass &Device to callbacks
 without exclusive access
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763960974.2052940.5548338637710480836.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 00:20:09 +0000
References: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
To: SeungJong Ha <engineer.jjhama@gmail.com>
Cc: fujita.tomonori@gmail.com, tmgross@umich.edu, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch,
 hkallweit1@gmail.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 16:10:20 +0900 you wrote:
> The Rust PHY abstraction gives every driver callback a `&mut Device` and
> says that PHYLIB holds `phy_device->lock`, but phy_suspend() calls
> `suspend` without it, also right after the state machine drops the
> lock, and read_mmd and write_mmd run with the MDIO bus lock held
> instead. This was found while auditing the SAFETY comments of Rust
> abstractions against their C callers, and confirmed with Clang's
> context analysis [1].
> 
> [...]

Here is the summary with links:
  - [net-next,v6,1/2] rust: net: phy: make &mut Device mean exclusive access
    https://git.kernel.org/netdev/net-next/c/5d3d444eade1
  - [net-next,v6,2/2] rust: net: phy: pass &Device to suspend, read_mmd and write_mmd
    https://git.kernel.org/netdev/net-next/c/313b4355b27f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


