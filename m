Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275691;
	b=PfS3b1OSAvaEeWGWubNm4+jUItrXw1jHIpB46IewgLPwO7YlhFv6lvi6BQIiQhIfEYuv
	 WtHALoX0vZtxgDkmSBjj7kU6kEE/UmoV2IWWFMom32Q+ak5tcT/BRSR58+1q+f37P1DRM
	 8SsXuBBe/1FXj2TU3YKxBa0KEtR2wqoi1A72d22FvuueYABAEN1hXvWGS6inlPSMLqdC8
	 I6pOq02TctTu0eSOWuBcTn/zER52HQ9BnfIkwaxRDBcabnqIGQxKnxzN5tcQhktfQ79NR
	 Gfj+zIDEhmyONauk/LuyAawnyoNnwJ3GRq5yrHIZps5KaVQsyVkfgGj3dSlzFt4F8QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275691;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/AIB7CK1gPVpllWiyxeCnnZAOxbGKHQWX+nQtB+TTzk=;
	b=kJ+xl+SNMDlMdAzBkOoWWIlM9ASXRShCIt+4hh91zwj/3OYcrw5/qyA58kcEUq6idXjI
	 vusjjYih1QKyW5mtj9nWzHAVT5KBnN+wc2nU+HCryCNXWy67jMTBbJgxDsd98SiELuz+d
	 gIVne2V5qjcDfFBiaHi+GyriG7wflfn8HLdBGizusxbkhrXMGjEKUelnRy1FtzGkvZkfG
	 3pMffQsaTtCuJeai+r8TzV/tB0WqaEhuE8qaF9/YyO3mdSsPwHbJH2IfMtjqocY10jKul
	 k12WmdRtfafmepe5tXHudfeKalEnzC2CXZ8rnBdCsKmGFLFyij4MRDbLJp8Fh+IeLCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=G3x8EnIW;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E99F606A322;
	Thu,  3 Dec 2026 05:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E99F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=G3x8EnIW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796275684; bh=/AIB7CK1gPVpllWiyxeCnnZAOxbGKHQWX+nQtB+TTzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G3x8EnIW3JH7svLSKitqjAYTdxdHG8AWcBmMPwJHgz+aUJmmpbhrfON4dp2saAFqH
	 ww3vEMTvRsPz/GMl0vmR+hJTUjzdnE4eg07WuOCGQVMHVBHWvKcvv63tGhElfuk6B8
	 RbwLIm3LFLERAHASEBgNk5xWxEF+fha9jRiWQH0o=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 702172B2; Thu, 03 Dec 2026 13:28:02 +0800
X-QQ-mid: xmsmtpt1796275682tydjs9udf
Message-ID: <tencent_471395EE17D2572C67F2E24DD6B81F620408@qq.com>
X-QQ-XMAILINFO: OeJ9zRfntlNPqW2J0dkPizIQkmhr7IV1jN1AuwkmP/p/QtTmsPE88bgZTPgz4I
	 OrRYy1leYfbFHymD+p834pIB8mTxkKGD0JY9EruDST9ScWYsuAOiWgvV1O7vCihnNYeniqSKOLIa
	 QUoZ6plAQWYV/IRCXt1ouAPfbOBGg72Oqd4KymgNhWHa5/HFGL5hIyg612XExsux3+d2ZJXAyGHO
	 vxM4KauZp/U9oYT4rJappn7gdoe5/lLe2kEhjytCa02NkL2gOVCRtUxWpx+pa5W7sPMAbEk+3wv4
	 uMcmQFr4bWxIIP53DrnGAARjBemA25YCWCPacs47q/anUgaJiWuuSJTwXd8xf00ead83wgCSHsSG
	 8JnyBp7Hks8Ml9ZZhsEZbWe5aXLgqXZMJiD4sHmbpiWQ3bxCIqMqwOjxuFQhv+v7H1byUeaaC7vm
	 DDdwPkEIANobxHfjuDwV8Fm4UceB1Jby8lzixm3KhkrsWfrRFwc0HV3d85aGzu2PxF5sIZVK82q1
	 uUH0BUQ0nqzkHgmUn8f731J82k7ZoBfxyJwR6eGa+XvbLk5Zihg7so3/AjEDzwF4B/MLi+AdoQIB
	 GYKpbqAy6y1GXgQQANxNU2f94rjhldOy0msdjqEtBztfP6fteXp8i4vaImRpelUPpANg8LbntEbB
	 Q9U9+V5Z2mGGn9wO+/kWMkWEkFHuEoA20P/l4F4W4/3WrH43TTpOvASbNEbXZP8eSoDvS62IE0Um
	 Y0+Q6BxFl2RJafxjcQznh2JOovOqb5qeDu6mWj8WeYX5kJ/6yVFSL7PG5kouJbV1p5+B6MrBCUiP
	 E5lXHOx/diAOr5ox/qYwiiu7/STMeEm29+HWqRJqzH1cOJdIh6Wy54B/Xmf0oRLTYn8az/IZ8MIl
	 T4YFR5AkgxlrLOrHS5rK1kp56B6y69UoKShMd+LqfqhIuHNc32lBG/ng62Zh2Jut17EZTq3K2FfG
	 hc8KMdMIigck2mo3IsvK/NGLxU0RsOvnv7ch0inyDw++MuJ57+ylRhH3Xro8X6+W1X5PPWRE+g8N
	 cHVkZ2uxuyDK5XcAalZ8KJKL0sjzKGcUMBDbVJ+w==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Shuai Liu <847807867@qq.com>
To: poilandgginchi@gmail.com,
	aliceryhl@google.com,
	gregkh@linuxfoundation.org
Cc: arve@android.com,
	tkjos@android.com,
	brauner@kernel.org,
	cmllamas@google.com,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] rust_binder: unregister shrinker if binderfs initialization fails
Date: Thu,  3 Dec 2026 13:28:02 +0800
X-OQ-MSGID: <20261203134000.847807867.review-binder-v4@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203032206.1039135-1-poilandgginchi@gmail.com>
References: <20261203032206.1039135-1-poilandgginchi@gmail.com>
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

Hi Poil,

Reviewed-by: Shuai Liu <847807867@qq.com>

I reviewed the patch and verified it:

- Applied cleanly on top of master (d06ce6f1eb5ee).
- Build-tested with CONFIG_RUST=y and CONFIG_ANDROID_BINDER_IPC_RUST=y
  (clang 18, rustc 1.100); the Rust Binder object compiles cleanly.
- Boot-tested in QEMU: the Rust kernel KUnit suites pass and
  rust_binderfs mounts with the expected devices (binder, hwbinder,
  vndbinder, binder-control, features) and unmounts cleanly, no
  warnings in the boot log.
- The unregister() ordering is correct: shrinker_free() before
  list_lru_destroy(). mm/shrinker.c confirms shrinker_free() waits
  for in-flight callbacks via wait_for_completion() and never touches
  the caller-owned list_lru, so destroying the list_lru afterwards is
  safe and no double-destroy can happen (list_lru_destroy() is
  idempotent anyway).

One side note: the pre-existing Error::from_errno(ret) with ret == 0
in the shrinker_alloc() failure path of Shrinker::register() is
already addressed by Adhyansh Verma's pending patch "rust_binder:
return ENOMEM on shrinker allocation failure", so nothing to do here.

Thanks,
Shuai Liu

