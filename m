Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726990;
	b=RT9R6gHWpDvoWKsAbr0KKT6Fwd7LTYilZwiv1ZbHhCmI6k2qyCJun63fgDSOlq8yepz+
	 zF5hvVqEk1z2Sgu48qzvAllgLwnvuA1Ua462uPRpPrkD0AmA6trRZ9Y9iFeI3hGkcKFcJ
	 4o1qwnCGjRva4WdtzM5k26HHzgH2co3LpO6KOFo+F+FhOtmT4y6ikV4IzPf1AEZEoZf4w
	 NpIGxwzBwq8huWKXrlgEWQKqz6e2FUJzKeXqoRzFtMKVaCtmuSv18ngBcGtaJHBcZeH0l
	 KXl0fPY2HqKMoN4/cs3w8ZVd/+GhLm3uNu7ODmbTCuyKVoxx5skhPgYvuZfRqVJcyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Je80LBC4SXoFTkGqjV/erOgK9F9JSH7ChHgeJVubRJc=;
	b=1/MCLdQWTxnbF1PhzWehYevWd9jp8aEmBK0T/zbzYDcE/pD6q6okF+pThBlgvn2h08Oh
	 XJazR4V9XoK05CqWKZErbcgkUloTy0zFDi9g6Vxij1uq6boLMl5xvr+xLeqLsFhuR5vmZ
	 TIaR6aFaPHpdfekjuMtSn+JAtFYg5IHx6SkAckz51wknqqnzEWh+9kYKCEsxFrcs6DxPB
	 BA/WrOPXgkUAjy4hMpi4O9rVD20WUoI5hPJWVafivPeK4beqPN7CGsCiOD0few2e21Jjm
	 pTZvHggRRGrlVrHC4U7Z8qvdpREl18W0r6NFiR3Ii1nsI8lO0e2URBV6bq9QIegpJbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTCYTay1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCA4606A31D;
	Tue,  8 Dec 2026 10:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTCYTay1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903571F00A04;
	Tue,  8 Dec 2026 10:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726990;
	bh=Je80LBC4SXoFTkGqjV/erOgK9F9JSH7ChHgeJVubRJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bTCYTay1wwLIi5hIzS92Mk7Q9Po6w/5aZsMwLoJRQ42lUdzTxtYKHyuZRBaQCkIA5
	 k5uMyR4mtzKuSHwhwp2QSbX716ENT+jms63a941rakRm5Agcwn2spyF8P2TX+HVkUf
	 FGTJ67hs7HgBksPJ5xC8uG45p2cZle2MJ2b08SZomkxvpBoMtRLU5WM5UPyqGdRXJ0
	 4jJawQqBS5bkZPtQsy6N4x4/fNmwTmMrJtzFi12exwMzRTROcGVr0acbcgz813djeH
	 jQldsswy1XodF87ZabNySErC1MzmrhB+FKsokRqkRf18ENxTXuKEjOte+zDbk5S5/V
	 8ptFdBNugOnfw==
From: Miguel Ojeda <ojeda@kernel.org>
To: lyude.paul@maintainer.cc
Cc: linux-kernel@vger.kernel.org,
	ojeda@kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: Update my email in MAINTAINERS
Date: Tue,  8 Dec 2026 11:49:39 +0100
Message-ID: <20261208104939.11703-1-ojeda@kernel.org>
In-Reply-To: <20261130231409.332971-1-lyude.paul@maintainer.cc>
References: <20261130231409.332971-1-lyude.paul@maintainer.cc>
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

On Mon, 30 Nov 2026 18:14:06 -0500 Lyude Paul <lyude.paul@maintainer.cc> wrote:
>
> Update the email address I use for various rust subsystems, since I'm no
> longer using my redhat.com email address.
>
> Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>

Applied to `rust-fixes` -- thanks!

Cheers,
Miguel
