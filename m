Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967655;
	b=oIIucAN/3GCWmuUoVGb2HKCObEmWLqrCvQzQeGHwDJQxR9RByEOJntjNGGqwPp8fHgGc
	 cP/onzwgoe4Xor3tYlesB1VHXul8DNS2Zba1npjUZVD7XAHEjsBIMuqQOPdUfRxEDc/aI
	 zpdpsW9fbBQqo3Tu7p/4EhZhHXPUtKSBd/M1rHgf0shMzIah5VAfmfQI3ES5hVM/6nh4X
	 UVXDqhTSDkoAnzPvpOEEfLXwZENaIrnaQogbN8LgwSYnYYIQHWM5bCpvhx6IhcTpU9ZVf
	 JEqPtKV7sfMZinukAP0Cvg/TbnJeXHLbDVLetAbT6WlkniMiYSvRPKihHKb+po5L4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967655;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=FuxunzCQxFjvETlwW64VWC7qSBTUtYhhAReLeQ7Aek4=;
	b=kGX8tPemIpbFAcqdh9DCN6EL1DjmrFQusndMPGH/5JV0lthU75ONHCvMQHH1EN0qyxQy
	 LqDLwjH6BgTPc5hALhETPJhFRdzuhaW473CmL4/g1tMwmaMmUckJYwBTmJSFe1vcAWNLu
	 A4uxyCjORVxSqnQ9N1tetqKmAmSX0eSDE6+j5XMtRUF66X4IHzyAkU+XhM6Yj4Oi8Zpxe
	 3iRGhnhPjP9Tth+1PkCRdaMBidjyhGh5zMZ+rU5/d++D4XZZ2+XQcCDFGE12hlWgvA/gG
	 tn7pwDs8ZbG4VuA32hi4FzCjqWyi+akVxTDrMsk7ZD0hr9jMSfxXUtQ4HsumBQySFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BTk6/Ubu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE153606A31A;
	Tue, 22 Dec 2026 19:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTk6/Ubu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA33D1F000DA;
	Tue, 22 Dec 2026 19:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967655;
	bh=FuxunzCQxFjvETlwW64VWC7qSBTUtYhhAReLeQ7Aek4=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=BTk6/UbuDIrKxNJIXWDIzJUtxesWZurzZiZNHs+Yh/I2cN8r/pzwVr0O6DQmlPY5f
	 fryRcZZdwovblR+NevI2LjV7ppOVZFELwQKf/jaoSysiTXkZDp5yzZoI3rNRs5GwFy
	 fDIOGbLvdJOPY2HZ7M8M6FZuLSLhe6/WUT7ZgbrMlq4aq4lCVbRIjvBG91NsFaQhfM
	 uTEdLo0Hu6F3Yrag4dOkwHZ/Na/b0Qe5SnYjiOdS/vj1ZOotCvjzjI+b6SThclkjXZ
	 kREAFo8OSRLf6eoyJnTLzsk9FLIXcSvKP/p8ey3iKyQkF7H/BL6LJDySrMh/ND05la
	 JMHHQ3qgHjUSw==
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
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 20:27:32 +0100
Message-Id: <DNRIC8V7G7GI.1BD06DK8OZJCT@kernel.org>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Saravana Kannan"
 <saravanak@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>,
 <driver-core@lists.linux.dev>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [GIT PULL] Driver core changes for 7.5-rc1
References: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
 <CAHk-=whwNAMN6XumJB2iovH7rtK-xSnTb2pOdw3SJ7u1M8cioA@mail.gmail.com>
In-Reply-To: <CAHk-=whwNAMN6XumJB2iovH7rtK-xSnTb2pOdw3SJ7u1M8cioA@mail.gmail.com>

On Tue Dec 22, 2026 at 8:18 PM CET, Linus Torvalds wrote:
> Me, I'm just a monkey on crack, and have no idea how people actually
> use the driver_override in special cases. I've merged it all because
> clearly we do want to not have all those bogus reports, so this is
> just me sending out a random note as part of me desperately trying to
> merge up things before I shut my office down.

No, I do think you have a point. I found the ones you mentioned, plus few m=
ore,
as well. I did send a patch series [1] to fix them up and at least for two =
of
them the corresponding maintainers did already confirm to actually rely on
driver_override.

Thanks,
Danilo

[1] https://lore.kernel.org/driver-core/20261220231616.2142382-1-dakr@kerne=
l.org/
