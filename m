Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796935261;
	b=n2ou/sivESobTaEKyZ59NTPUYpATju8Mo3x/BtXogOvYElH1iiVPbuSOdpejIZVBIIGM
	 /fzN7f2OAs2JNShKGeij9vSdMT5J1WiP1frkJSajeszXsbRWjwX0tYztBdE/G4ksdVzAq
	 M0Qu//fWxdHbHa52ixoTgSrjU9qkiSGkXcOvnwuuN0kgMpYeQrejpIwqod4I0jFcdJ6qS
	 6NEmU8J5/qm9S2oSnW2Cd7HupJk3LoW0UxU5KGlGjsZTcrUrKxrqxJhE4MW/33BYp13gQ
	 FTrTrvnj8A53vPAOdOQaX18Mh6hKXx8PX/i4x8nD0Ai1mNPff+/Wk1/Cupuja4ds8Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935261;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gd1tCLTOsS0SowYgDqp6yYvaU3uwc5AL8ASM9jRhB68=;
	b=j61j3+GlQtU89zjXk4NiTSBFJcCH2l08YJWU/+1GOLT1CFxQdvNMpwnkiSLrvfK13NlE
	 U7LlCJUJMY9bmoAEsVJeH/Ra7NLGXPi1vZaggnCBUOqbHvoHytzaQ7L1BNHzhBoGyegtt
	 RZyWpnLsRqUQG1C2sROd+02lQi9ZD4rjpqSHKuITooia+7V80pCidBD92r1A1NWI4oNAj
	 Ax3KoZUVwiX+Mvon0eaV0UxcAZcpuh5GImCo31bCKE0riTiPsFKl7/TRAQpEvDxJuPiki
	 1DkW2qy94v7f/BTas69tT6BxJMWK5V6ktAn8MxGIWk3TVeF3ipwYFpDzoi+HLdxS2Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=X0ZByUmA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6530606A31A;
	Thu, 10 Dec 2026 20:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6530606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=X0ZByUmA
ARC-Seal: i=1; a=rsa-sha256; t=1796935240; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SgfCz9H/JUidePr7uDkOKGUXFfiehqH3zKFaP8fH/wsDhAIjb3p0aP1lrhJ+X0suyzvpfcVvxArms7z0ThRh9lvSNGeFHKJRDjHk4FKzh2kYOiwZif2wUc/UGaMvZ3VE0CTyunvTzn1pLazHPMhhvqle9CtUKovK57JZN5gyUGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796935240; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=gd1tCLTOsS0SowYgDqp6yYvaU3uwc5AL8ASM9jRhB68=; 
	b=Waz0pjb1OBgUkonxCTQoJoAYGSxZGv8U3xDzkwtn41L+T2PHB5AnRiFpGaMUbwDLZo3BY0+lDXkLOrXMi4ywzskQsP4rKz6hhD1r+DsNy6bwartwqJF1cDIe/omgqO0Pv4w4MZcX5KEICh0cBEmL+513uMN+Jsphdn7ZUpL5jY0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=X0ZByUmAQAQcuhDhnb3vw5lMuCjdf7G6eETWC6QJMgIDWLPTsRkumujzRcp26LOoJCPCvNIroZzVBf9S7VTxj0sfmjJ8jfNXKe1g+gF8O2QvE/02KDfmeZy9KMK0Kuh5U19zukrCUXNI/4MuH6AOONuvRaF3JVwbmNGwk30rrt0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=gd1tCLTOsS0SowYgDqp6yYvaU3uwc5AL8ASM9jRhB68=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796935239328807.8561599043983;
	Thu, 10 Dec 2026 12:40:39 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Thu, 10 Dec 2026 13:40:34 -0700
Subject: [PATCH v3 1/2] drm/tyr: get preallocated gpuva before mapping
 starts
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-b4-mark_failed-v3-1-a5dbafa06de5@collabora.com>
References: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
In-Reply-To: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, sunke@kylinos.cn, 
 Daniel Almeida <daniel.almeida@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1340;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=TMdWNUk868j+Wx2eMoiBNie7MYWxCCfiEk1nlBPwd2o=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNnSfK4H3/2WTZ31dJPRhoLfXix9ex5NdK2doaBn7PvlI
 Ovsu9d/dZSwMIhxMciKKbKctTfqEa96b6Q7/38zzBxWJpAhDFycAjCRf7cZ/hmwy6/Yx2fz4/fP
 Ba9/JIpXmujPblPwPZiYwXVjWfFGwwMM30uuRYTyOhxVXfP9uF7SZW2TIE2/HdJ2t4Ovf6hYMW8
 DNwA=
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB

Currently, it is possible for a page table mapping to succeed, while the
call to obtain a preallocated gpuva could fail, so that an error is
returned before gpuvm is updated with the new mapping.

Avoid this scenario by obtaining the preallocated gpuva before the page
table is modified.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 drivers/gpu/drm/tyr/vm.rs | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 62d1d37db413..345d3e9c2b32 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -658,6 +658,9 @@ fn sm_step_map<'op>(
             return Err(EINVAL);
         }
 
+        // Return any error here before modifying the page table.
+        let gpuva = context.preallocated_gpuva()?;
+
         let sgt = op.obj().sg_table(context.dev).inspect_err(|e| {
             dev_err!(context.dev, "Failed to get sg_table: {:?}", e);
         })?;
@@ -728,7 +731,6 @@ fn sm_step_map<'op>(
             return Err(EINVAL);
         }
 
-        let gpuva = context.preallocated_gpuva()?;
         let op = op.insert(gpuva, GpuVaData { prot });
 
         Ok(op)

-- 
2.56.0

