Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784217;
	b=3NXsa1Lbq1C8UX8MQ+OlKrpI5zXpCcHY+6Iq/muOyJcRINuaqhg6yRUucNhloRl441IT
	 8o0O500Dusz9kQR03p/JWwM7nHg/ftGan9tuh2Xaz4r8tRkqr8pEgP8njiCnuXyP1prw4
	 SkBbe06zwpdEk8w9l6kJ4aTVRyh2GgSutnlHvR7H4cY0S23hYFDhY6n2x/gKNoJ8JkTg4
	 FRyC4ymoBnqPEAyfNQraUM9iXWw1NrZ5RktwORXBSqPeMll1bf2VrRkgrZZbtrH0QFHZe
	 WIj6vphttwJXp7FIE5ZpNKM/FeyRtGzMbV47s28i/Nm6wYK+k/QgW8Xmi7Eq/KhesuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784217;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Y0f/NgKdhuWD8/3xlXqHqxqDHukVPDOUmG4Oddz6Oiw=;
	b=QQZpRUdaUDiytDuzn3KYrynXM8BPtdo6EEv4+cdYqVfyMVeMsepvXHXAxQ6+UVFAKq8/
	 mCJ/+8LtUyEioghgszfA8yQhpTajajaj/0Ov8NHm9HwOaXTtG0fRls0hyHmZiLRxhnhnj
	 h8yZBIfpg9YTRj0O9dITG0ZpdkVtQq8wRgJUTmSCq5djn+yp5auwj2yidbp9keUQudzgl
	 utMhFgJb93Id0W+Fn15MFrTEpCxmkjMEOHriRUCPTzJr4ORMQUf5SchtVjyhc0a+d/8LC
	 Skh2F4miWle1ZjFuvcVP6cJI6bf1JQ+yn/GjRDvL3vU4X+ddnOQD9E8Ua0K2hjPD9Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZW1WM2/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6524606A338;
	Sun, 20 Dec 2026 16:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZW1WM2/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3DB1F000E7;
	Sun, 20 Dec 2026 16:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784217;
	bh=Y0f/NgKdhuWD8/3xlXqHqxqDHukVPDOUmG4Oddz6Oiw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZW1WM2/XtXrhsQdsa/hqaxpGEGPP+Sn4e3FltaxsS2lK2Xwhffli5wGr4dgDO7WCR
	 a1XfQ4YqkvA7KFUzfztV9Z49qUEGbIMBa+ipDTSlLKVhLQMy74wiAjLewEv//NobjB
	 aDZZV1fhGnHtYZ5a/xUtYWsV2iM+GFEdHoH7aUUfnSrfGi25I7T0M02T5+Fsuas4RI
	 LAWXvNBLf1IraDMx4f/Uy0ZfDnrQ2unOqKkDhvoZiXeVQ3MRvszakqIF4FTC6eduYa
	 O1Dz/rvyfquRzFoGmPC4fLcVD95ymQEk4P6eET7q/UQozfvU48Iioe+mZbzuZzg3io
	 K7LGclKK54f0w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB2E3AA9A89;
	Sun, 20 Dec 2026 16:30:17 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] rust: net: phy: mark trivial C wrappers as
 inline
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778421599.2853779.17104140560550068890.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 16:30:15 +0000
References: <20261219221329.9943-1-kylesonfon@gmail.com>
In-Reply-To: <20261219221329.9943-1-kylesonfon@gmail.com>
To: Kyle Stanfield <kylesonfon@gmail.com>
Cc: fujita.tomonori@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ojeda@kernel.org, netdev@vger.kernel.org,
 rust-for-linux@vger.kernel.org, andrew@lunn.ch, tmgross@umich.edu,
 willemb@google.com, horms@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 14:13:29 -0800 you wrote:
> When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=y, the following
> trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
> vmlinux:
> 
>   T <kernel::net::phy::Device>::read_paged
>   T <kernel::net::phy::Device>::resolve_aneg_linkmode
>   T <kernel::net::phy::Device>::genphy_soft_reset
>   T <kernel::net::phy::Device>::init_hw
>   T <kernel::net::phy::Device>::start_aneg
>   T <kernel::net::phy::Device>::genphy_resume
>   T <kernel::net::phy::Device>::genphy_suspend
>   T <kernel::net::phy::Device>::genphy_update_link
>   T <kernel::net::phy::Device>::genphy_read_lpa
>   T <kernel::net::phy::Device>::genphy_read_abilities
>   T <kernel::net::phy::Registration as core::ops::drop::Drop>::drop
>   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read
>   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::write
>   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read_status
>   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read
>   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::write
>   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read_status
> 
> [...]

Here is the summary with links:
  - [net-next,v3] rust: net: phy: mark trivial C wrappers as inline
    https://git.kernel.org/netdev/net-next/c/c3fe214d9c32

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


